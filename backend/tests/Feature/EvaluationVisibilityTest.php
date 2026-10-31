<?php

namespace Tests\Feature;

use App\Models\Attendance;
use App\Models\Evaluation;
use App\Models\EvaluationCriterion;
use App\Models\InternshipDeployment;
use App\Models\Notification;
use App\Models\School;
use App\Models\User;
use App\Services\DefaultEvaluationCriteria;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Mail;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

/**
 * The coordinator chooses whether interns can read their own evaluations or only the supervisor (and the
 * school's coordinator and Dean) can. The default stays "interns can read them".
 */
class EvaluationVisibilityTest extends TestCase
{
    use RefreshDatabase;

    private InternshipDeployment $dep;
    private User $sup;
    private User $intern;
    private User $coordinator;

    protected function setUp(): void
    {
        parent::setUp();
        Mail::fake();
        $this->seed(\Database\Seeders\InternovaSeeder::class);
        $this->dep = InternshipDeployment::firstOrFail();
        $this->dep->update(['status' => 'active', 'required_hours' => 8]);
        $this->sup = User::where('email', 'supervisor@internova.test')->firstOrFail();
        $this->intern = User::findOrFail($this->dep->intern_id);
        $this->coordinator = User::where('email', 'coordinator@internova.test')->firstOrFail();
        Evaluation::query()->delete();
        EvaluationCriterion::where('school_id', $this->dep->school_id)->delete();
        DefaultEvaluationCriteria::seedFor($this->dep->school_id);
        Attendance::create([
            'deployment_id' => $this->dep->id, 'attendance_date' => '2026-09-01',
            'clock_in' => '2026-09-01 00:00:00', 'clock_out' => '2026-09-01 08:00:00', 'status' => 'approved',
        ]);
    }

    private function evaluate(): int
    {
        Sanctum::actingAs($this->sup);
        $this->postJson('/api/supervisor/evaluations/manual', [
            'deployment_id' => $this->dep->id, 'evaluation_date' => '2026-09-02', 'overall_score' => 88, 'remarks' => 'Good',
        ])->assertOk();

        return Evaluation::where('deployment_id', $this->dep->id)->value('id');
    }

    private function setVisible(bool $visible): void
    {
        Sanctum::actingAs($this->coordinator);
        $this->patchJson('/api/coordinator/evaluation-visibility', ['visible_to_intern' => $visible])
            ->assertOk()->assertJsonPath('visible_to_intern', $visible);
    }

    private function internNotifications(): int
    {
        return Notification::where('user_id', $this->intern->id)->whereIn('type', ['evaluation_submitted', 'evaluation_updated'])->count();
    }

    public function test_by_default_the_intern_reads_the_evaluation_as_before(): void
    {
        $this->evaluate();

        Sanctum::actingAs($this->coordinator);
        $this->getJson('/api/coordinator/evaluation-visibility')->assertOk()->assertJsonPath('visible_to_intern', true);

        Sanctum::actingAs($this->intern);
        $this->getJson('/api/intern/evaluations')->assertOk()->assertJsonPath('hidden', false)->assertJsonCount(1, 'evaluations');
        $this->getJson('/api/intern/profile-summary')->assertOk()->assertJsonPath('evaluations_count', 1)->assertJsonPath('evaluations_hidden', false);
        $this->assertSame(1, $this->internNotifications());
    }

    public function test_when_kept_for_the_supervisor_the_intern_gets_nothing(): void
    {
        $this->setVisible(false);
        $this->evaluate();

        Sanctum::actingAs($this->intern);
        $this->getJson('/api/intern/evaluations')->assertOk()->assertJsonPath('hidden', true)->assertJsonCount(0, 'evaluations');

        $summary = $this->getJson('/api/intern/profile-summary')->assertOk()->json();
        $this->assertSame(0, $summary['evaluations_count']);
        $this->assertNull($summary['latest_evaluation_score']);
        $this->assertTrue($summary['evaluations_hidden']);

        // No "new evaluation" notification, and no evaluation line in the intern's next steps.
        $this->assertSame(0, $this->internNotifications());
        $queue = $this->getJson('/api/intern/dashboard')->assertOk()->json('queue');
        $this->assertNotContains('evaluation', collect($queue)->pluck('key')->all());
    }

    public function test_the_supervisor_coordinator_and_dean_still_see_it_and_an_edit_stays_quiet_for_the_intern(): void
    {
        $this->setVisible(false);
        $id = $this->evaluate();

        Sanctum::actingAs($this->sup);
        $this->getJson('/api/supervisor/evaluations')->assertOk()->assertJsonFragment(['id' => $id]);
        $this->patchJson("/api/supervisor/evaluations/{$id}", ['overall_score' => 90, 'evaluation_date' => '2026-09-02'])->assertOk();
        $this->assertSame(0, $this->internNotifications());

        Sanctum::actingAs($this->coordinator);
        $this->getJson('/api/coordinator/evaluations')->assertOk()->assertJsonFragment(['id' => $id]);

        Sanctum::actingAs(User::where('email', 'dean@internova.test')->firstOrFail());
        $this->getJson('/api/dean/evaluations')->assertOk()->assertJsonFragment(['id' => $id]);
    }

    public function test_the_interns_own_narrative_report_leaves_the_evaluation_out_but_the_coordinators_copy_keeps_it(): void
    {
        $this->setVisible(false);
        $this->evaluate();

        Sanctum::actingAs($this->intern);
        $this->assertNull($this->getJson('/api/intern/portfolio/narrative-report')->assertOk()->json('evaluation'));

        Sanctum::actingAs($this->coordinator);
        $this->assertNotNull($this->getJson("/api/coordinator/interns/{$this->dep->id}/narrative-report")->assertOk()->json('evaluation'));
    }

    public function test_switching_back_shows_the_evaluation_again(): void
    {
        $this->setVisible(false);
        $this->evaluate();
        $this->setVisible(true);

        Sanctum::actingAs($this->intern);
        $this->getJson('/api/intern/evaluations')->assertOk()->assertJsonPath('hidden', false)->assertJsonCount(1, 'evaluations');
    }

    public function test_only_a_coordinator_can_change_it_and_only_for_their_own_school(): void
    {
        Sanctum::actingAs($this->sup);
        $this->patchJson('/api/coordinator/evaluation-visibility', ['visible_to_intern' => false])->assertForbidden();
        Sanctum::actingAs($this->intern);
        $this->patchJson('/api/coordinator/evaluation-visibility', ['visible_to_intern' => false])->assertForbidden();

        Sanctum::actingAs($this->coordinator);
        $this->patchJson('/api/coordinator/evaluation-visibility', [])->assertStatus(422);
        $this->patchJson('/api/coordinator/evaluation-visibility', ['visible_to_intern' => 'maybe'])->assertStatus(422);

        $other = School::create(['school_code' => 'OTH-1', 'school_name' => 'Other School', 'status' => 'active']);
        $this->setVisible(false);
        $this->assertTrue(School::evaluationsVisibleToIntern($other->id));
        $this->assertFalse(School::evaluationsVisibleToIntern($this->dep->school_id));
    }
}
