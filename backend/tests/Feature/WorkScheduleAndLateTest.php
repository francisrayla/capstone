<?php

namespace Tests\Feature;

use App\Models\Attendance;
use App\Models\Company;
use App\Models\InternshipDeployment;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Queue;
use Illuminate\Support\Facades\Storage;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

/**
 * The company's working hours (set by its supervisors), the Late mark on a time in, and the end date that the
 * system computes from the start date and the required hours.
 */
class WorkScheduleAndLateTest extends TestCase
{
    use RefreshDatabase;

    private InternshipDeployment $dep;
    private User $intern;
    private User $supervisor;

    protected function setUp(): void
    {
        parent::setUp();
        Mail::fake();
        Queue::fake();
        Storage::fake('public');
        $this->seed(\Database\Seeders\InternovaSeeder::class);
        $this->dep = InternshipDeployment::firstOrFail();
        Attendance::where('deployment_id', $this->dep->id)->delete();
        Company::whereKey($this->dep->company_id)->update(['latitude' => null, 'longitude' => null]);
        $this->dep->update(['start_date' => '2026-09-01', 'status' => 'active', 'required_hours' => 500]);
        $this->intern = User::findOrFail($this->dep->intern_id);
        $this->supervisor = User::where('email', 'supervisor@internova.test')->firstOrFail();
        Carbon::setTestNow(Carbon::parse('2026-10-14 01:00:00', 'UTC')); // 9:00 AM in Manila, a Wednesday
    }

    protected function tearDown(): void
    {
        Carbon::setTestNow();
        parent::tearDown();
    }

    private function setSchedule(array $payload = []): \Illuminate\Testing\TestResponse
    {
        Sanctum::actingAs($this->supervisor);

        return $this->putJson('/api/supervisor/attendance-settings', $payload + ['work_start' => '08:00', 'work_end' => '17:00', 'late_grace_minutes' => 10]);
    }

    private function clockIn()
    {
        Sanctum::actingAs($this->intern);

        return $this->post('/api/intern/attendance/clock-in', [
            'selfie' => UploadedFile::fake()->image('s.png'), 'latitude' => 14.5, 'longitude' => 121.0,
        ], ['Accept' => 'application/json']);
    }

    // ---- working hours ------------------------------------------------------------------------

    public function test_a_supervisor_sets_the_company_working_hours_and_everyone_at_the_company_sees_them(): void
    {
        $this->setSchedule()->assertOk()
            ->assertJsonPath('schedule.work_start', '08:00')
            ->assertJsonPath('schedule.work_end_label', '5:00 PM')
            ->assertJsonPath('schedule.hours_per_day', 8)
            ->assertJsonPath('schedule.late_grace_minutes', 10);

        $this->getJson('/api/supervisor/attendance-settings')->assertJsonPath('schedule.schedule_set', true);
        $this->assertDatabaseHas('companies', ['id' => $this->dep->company_id, 'late_grace_minutes' => 10]);
    }

    public function test_the_end_time_must_be_after_the_start_and_both_are_needed(): void
    {
        $this->setSchedule(['work_start' => '17:00', 'work_end' => '08:00'])->assertStatus(422)->assertJsonValidationErrors('work_end');
        $this->setSchedule(['work_start' => '08:00', 'work_end' => null])->assertStatus(422)->assertJsonValidationErrors('work_end');
        $this->setSchedule(['late_grace_minutes' => 500])->assertStatus(422)->assertJsonValidationErrors('late_grace_minutes');
    }

    public function test_clearing_the_hours_turns_the_schedule_off(): void
    {
        $this->setSchedule()->assertOk();
        $this->setSchedule(['work_start' => null, 'work_end' => null])->assertOk()->assertJsonPath('schedule.schedule_set', false);
    }

    public function test_an_intern_cannot_set_the_working_hours(): void
    {
        Sanctum::actingAs($this->intern);
        $this->putJson('/api/supervisor/attendance-settings', ['work_start' => '08:00', 'work_end' => '17:00'])->assertForbidden();
    }

    // ---- late ---------------------------------------------------------------------------------

    public function test_a_time_in_after_the_start_is_marked_late_and_shown_to_the_supervisor(): void
    {
        $this->setSchedule()->assertOk();

        $this->clockIn()->assertSuccessful();
        $row = Attendance::where('deployment_id', $this->dep->id)->firstOrFail();
        $this->assertSame(60, $row->late_minutes);

        Sanctum::actingAs($this->intern);
        $mine = collect($this->getJson('/api/intern/attendance')->assertOk()->json('records'))->firstWhere('id', $row->id);
        $this->assertTrue($mine['late']);
        $this->assertSame('Late by 1 h', $mine['late_label']);

        Sanctum::actingAs($this->supervisor);
        $list = $this->getJson('/api/supervisor/attendance')->assertOk()->json('records');
        $this->assertSame('Late by 1 h', collect($list)->firstWhere('id', $row->id)['late_label']);
    }

    public function test_a_time_in_within_the_grace_period_is_on_time(): void
    {
        $this->setSchedule()->assertOk();
        Carbon::setTestNow(Carbon::parse('2026-10-14 00:10:00', 'UTC')); // 8:10 AM, exactly the 10 minute grace

        $this->clockIn()->assertSuccessful();

        $this->assertNull(Attendance::where('deployment_id', $this->dep->id)->firstOrFail()->late_minutes);
    }

    public function test_one_minute_past_the_grace_is_late(): void
    {
        $this->setSchedule()->assertOk();
        Carbon::setTestNow(Carbon::parse('2026-10-14 00:11:00', 'UTC')); // 8:11 AM

        $this->clockIn()->assertSuccessful();

        $this->assertSame(11, Attendance::where('deployment_id', $this->dep->id)->firstOrFail()->late_minutes);
    }

    public function test_nobody_is_late_while_the_company_has_no_schedule(): void
    {
        $this->clockIn()->assertSuccessful();

        $this->assertNull(Attendance::where('deployment_id', $this->dep->id)->firstOrFail()->late_minutes);
    }

    public function test_a_corrected_time_in_works_out_late_again(): void
    {
        $this->setSchedule()->assertOk();
        $this->clockIn()->assertSuccessful();
        $row = Attendance::where('deployment_id', $this->dep->id)->firstOrFail();
        $this->assertSame(60, $row->late_minutes);

        $row->update(['clock_in' => Carbon::parse('2026-10-14 00:00:00', 'UTC')]); // corrected to 8:00 AM
        $this->assertNull($row->fresh()->late_minutes);
    }

    // ---- the end date -------------------------------------------------------------------------

    public function test_the_end_date_is_computed_from_the_start_date_and_the_hours(): void
    {
        // 40 hours of 8 = 5 working days from Wednesday Oct 14: 14, 15, 16, 19, 20.
        $this->dep->update(['start_date' => '2026-10-14', 'required_hours' => 40]);
        $this->assertSame('2026-10-20', $this->dep->fresh()->end_date->toDateString());

        // The start on a Saturday begins on the Monday.
        $this->dep->update(['start_date' => '2026-10-17', 'required_hours' => 8]);
        $this->assertSame('2026-10-19', $this->dep->fresh()->end_date->toDateString());
    }

    public function test_changing_the_hours_or_the_start_date_moves_the_end_date(): void
    {
        $this->dep->update(['start_date' => '2026-10-14', 'required_hours' => 40]);
        $this->dep->update(['required_hours' => 80]);
        $this->assertSame('2026-10-27', $this->dep->fresh()->end_date->toDateString());

        $this->dep->update(['start_date' => '2026-10-21']);
        $this->assertSame('2026-11-03', $this->dep->fresh()->end_date->toDateString());
    }

    public function test_a_shorter_company_day_pushes_the_end_date_out(): void
    {
        $this->dep->update(['start_date' => '2026-10-14', 'required_hours' => 40]);
        $this->assertSame('2026-10-20', $this->dep->fresh()->end_date->toDateString());

        // 9:00 to 13:00 is a 4 hour day (no lunch hour is taken off a short day): 10 working days.
        $this->setSchedule(['work_start' => '09:00', 'work_end' => '13:00'])->assertOk();
        $this->assertSame('2026-10-27', $this->dep->fresh()->end_date->toDateString());
    }

    public function test_the_lunch_hour_is_not_counted_in_a_long_day(): void
    {
        $company = Company::findOrFail($this->dep->company_id);
        $company->update(['work_start' => '08:00:00', 'work_end' => '17:00:00']);
        $this->assertSame(8.0, $company->fresh()->hoursPerDay());
        $company->update(['work_start' => '08:00:00', 'work_end' => '12:00:00']);
        $this->assertSame(4.0, $company->fresh()->hoursPerDay());
    }

    public function test_the_coordinator_no_longer_types_an_end_date(): void
    {
        $coordinator = User::where('email', 'coordinator@internova.test')->firstOrFail();
        Sanctum::actingAs($coordinator);
        $company = Company::findOrFail($this->dep->company_id);

        $this->postJson('/api/coordinator/interns', [
            'first_name' => 'Nora', 'last_name' => 'Santos', 'email' => 'nora.santos@example.com', 'course' => 'Bachelor of Science in Information Technology',
            'company_id' => $company->id, 'start_date' => '2026-10-14', 'end_date' => '2027-12-31',
        ])->assertOk();

        $created = InternshipDeployment::whereHas('intern', fn ($q) => $q->where('email', 'nora.santos@example.com'))->firstOrFail();
        $this->assertSame($created->computeEndDate()->toDateString(), $created->end_date->toDateString());
        $this->assertNotSame('2027-12-31', $created->end_date->toDateString());
    }
}
