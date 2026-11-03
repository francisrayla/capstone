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
 * Once the supervisor's time out has passed (plus a 10 minute grace) the intern can no longer time in, and a shift
 * that was never closed is timed out at the supervisor's time out, not 8 hours after the time in.
 */
class AfterHoursAttendanceTest extends TestCase
{
    use RefreshDatabase;

    private InternshipDeployment $dep;
    private User $intern;

    protected function setUp(): void
    {
        parent::setUp();
        Mail::fake();
        Queue::fake();
        Storage::fake('public');
        $this->seed(\Database\Seeders\InternovaSeeder::class);
        $this->dep = InternshipDeployment::firstOrFail();
        Attendance::where('deployment_id', $this->dep->id)->delete();
        Company::whereKey($this->dep->company_id)->update(['latitude' => null, 'longitude' => null, 'work_start' => '08:00:00', 'work_end' => '17:00:00']);
        $this->dep->update(['start_date' => '2026-09-01', 'status' => 'active', 'required_hours' => 500]);
        $this->intern = User::findOrFail($this->dep->intern_id);
    }

    protected function tearDown(): void
    {
        Carbon::setTestNow();
        parent::tearDown();
    }

    /** Sets "now" to a Manila clock time on Wednesday 14 October 2026. */
    private function at(string $manila): void
    {
        Carbon::setTestNow(Carbon::parse("2026-10-14 {$manila}", 'Asia/Manila')->utc());
    }

    private function clockIn()
    {
        Sanctum::actingAs($this->intern);

        return $this->post('/api/intern/attendance/clock-in', [
            'selfie' => UploadedFile::fake()->image('s.png'), 'latitude' => 14.5, 'longitude' => 121.0,
        ], ['Accept' => 'application/json']);
    }

    private function openShift(string $manilaIn): Attendance
    {
        return Attendance::create([
            'deployment_id' => $this->dep->id, 'attendance_date' => '2026-10-14', 'session' => 'full',
            'clock_in' => Carbon::parse("2026-10-14 {$manilaIn}", 'Asia/Manila')->utc(), 'status' => 'approved',
        ]);
    }

    public function test_the_intern_can_time_in_up_to_ten_minutes_after_the_time_out_and_not_after(): void
    {
        $this->at('17:10:00');
        $this->clockIn()->assertOk();

        Attendance::where('deployment_id', $this->dep->id)->delete();
        $this->at('17:11:00');
        $this->clockIn()->assertStatus(422)->assertJsonPath('code', 'after_hours')
            ->assertJsonPath('message', 'Working hours ended at 5:00 PM, so you can no longer time in today. If you worked later, ask your supervisor to log it for you.');
        $this->assertSame(0, Attendance::where('deployment_id', $this->dep->id)->count());
    }

    public function test_the_cutoff_and_the_auto_time_out_follow_the_grace_period_the_supervisor_set(): void
    {
        // Grace 20: still allowed at 17:20, closed at 17:21; the forgotten shift stays open until 17:20.
        Company::whereKey($this->dep->company_id)->update(['late_grace_minutes' => 20]);
        $this->at('17:20:00');
        $this->clockIn()->assertOk();
        Attendance::where('deployment_id', $this->dep->id)->delete();
        $this->at('17:21:00');
        $this->clockIn()->assertStatus(422)->assertJsonPath('code', 'after_hours');

        $shift = $this->openShift('11:00:00');
        $this->at('17:19:00');
        Attendance::autoCloseStale();
        $this->assertNull($shift->fresh()->clock_out);
        $this->at('17:20:01');
        Attendance::autoCloseStale();
        $this->assertSame('17:00', $shift->fresh()->clock_out->copy()->setTimezone('Asia/Manila')->format('H:i'));
    }

    public function test_with_no_grace_the_day_closes_exactly_at_the_time_out(): void
    {
        Company::whereKey($this->dep->company_id)->update(['late_grace_minutes' => 0]);
        $shift = $this->openShift('11:00:00');

        $this->at('17:00:30');
        $this->clockIn()->assertStatus(422)->assertJsonPath('code', 'after_hours');
        Attendance::autoCloseStale();
        $this->assertSame('17:00', $shift->fresh()->clock_out->copy()->setTimezone('Asia/Manila')->format('H:i'));
    }

    public function test_the_today_screen_says_why_clocking_in_is_closed_and_is_open_during_the_day(): void
    {
        Sanctum::actingAs($this->intern);

        $this->at('16:00:00');
        $this->getJson('/api/intern/attendance/today')->assertOk()->assertJsonPath('clock_block', null);

        $this->at('17:30:00');
        $this->getJson('/api/intern/attendance/today')->assertOk()->assertJsonPath('clock_block.code', 'after_hours');
    }

    public function test_a_company_with_no_schedule_has_no_cutoff(): void
    {
        Company::whereKey($this->dep->company_id)->update(['work_start' => null, 'work_end' => null]);

        $this->at('21:00:00');
        $this->clockIn()->assertOk();
    }

    public function test_an_offline_time_in_counts_when_it_was_taken_not_when_it_is_sent(): void
    {
        // Taken at 4:30 PM, sent at 6:00 PM: still inside the working day.
        $this->at('18:00:00');
        Sanctum::actingAs($this->intern);
        $taken = Carbon::parse('2026-10-14 16:30:00', 'Asia/Manila');
        $this->post('/api/intern/attendance/clock-in', [
            'selfie' => UploadedFile::fake()->image('s.png'), 'latitude' => 14.5, 'longitude' => 121.0,
            'is_offline' => 1, 'device_time' => $taken->toIso8601String(), 'device_now' => now()->toIso8601String(),
        ], ['Accept' => 'application/json'])->assertOk();
    }

    public function test_a_forgotten_shift_is_timed_out_at_the_supervisors_time_out_after_the_grace(): void
    {
        $shift = $this->openShift('11:00:00'); // timed in at 11:00 AM; the old rule would close it at 7:00 PM

        $this->at('17:05:00');
        Attendance::autoCloseStale();
        $this->assertNull($shift->fresh()->clock_out, 'still inside the grace period');

        $this->at('17:10:01');
        Attendance::autoCloseStale();
        $shift->refresh();
        $this->assertTrue($shift->auto_clocked_out);
        $this->assertSame('17:00', $shift->clock_out->copy()->setTimezone('Asia/Manila')->format('H:i'));
    }

    public function test_the_auto_time_out_never_makes_a_shift_longer_than_the_longest_shift(): void
    {
        $shift = $this->openShift('06:00:00'); // an early bird: 6 AM to 5 PM would be 11 hours

        $this->at('18:00:00');
        Attendance::autoCloseStale();

        $this->assertSame('14:00', $shift->fresh()->clock_out->copy()->setTimezone('Asia/Manila')->format('H:i'));
    }

    public function test_without_a_schedule_the_old_eight_hour_rule_still_applies(): void
    {
        Company::whereKey($this->dep->company_id)->update(['work_start' => null, 'work_end' => null]);
        $shift = $this->openShift('08:00:00');

        $this->at('15:59:00');
        Attendance::autoCloseStale();
        $this->assertNull($shift->fresh()->clock_out);

        $this->at('16:01:00');
        Attendance::autoCloseStale();
        $this->assertSame('16:00', $shift->fresh()->clock_out->copy()->setTimezone('Asia/Manila')->format('H:i'));
    }

    public function test_a_shift_from_an_earlier_day_is_closed_at_that_days_time_out(): void
    {
        $shift = Attendance::create([
            'deployment_id' => $this->dep->id, 'attendance_date' => '2026-10-13', 'session' => 'full',
            'clock_in' => Carbon::parse('2026-10-13 09:00:00', 'Asia/Manila')->utc(), 'status' => 'approved',
        ]);

        $this->at('08:00:00');
        Attendance::autoCloseStale();

        $this->assertSame('2026-10-13 17:00', $shift->fresh()->clock_out->copy()->setTimezone('Asia/Manila')->format('Y-m-d H:i'));
    }
}
