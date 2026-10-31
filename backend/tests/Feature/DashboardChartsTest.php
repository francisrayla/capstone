<?php

namespace Tests\Feature;

use App\Models\Attendance;
use App\Models\InternshipDeployment;
use App\Models\PaymentTransaction;
use App\Models\User;
use App\Services\ChartDataService;
use App\Support\LocalTime;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Mail;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

/** The numbers behind the dashboard charts: approved hours per week and money paid per month. */
class DashboardChartsTest extends TestCase
{
    use RefreshDatabase;

    private InternshipDeployment $dep;

    protected function setUp(): void
    {
        parent::setUp();
        Mail::fake();
        $this->seed(\Database\Seeders\InternovaSeeder::class);
        $this->dep = InternshipDeployment::firstOrFail();
        Attendance::query()->delete();
    }

    private function punch(string $date, string $status = 'approved', int $hours = 8): void
    {
        Attendance::create([
            'deployment_id' => $this->dep->id, 'attendance_date' => $date,
            'clock_in' => "{$date} 00:00:00", 'clock_out' => "{$date} " . sprintf('%02d', $hours) . ':00:00', 'status' => $status,
        ]);
    }

    public function test_weekly_hours_give_eight_weeks_oldest_first_with_zeros_filled_in(): void
    {
        $series = ChartDataService::weeklyHours([$this->dep->id]);

        $this->assertCount(8, $series);
        $this->assertSame(0.0, $series[0]['hours']);
        $this->assertLessThan($series[7]['start'], $series[6]['start'] . 'z');
        $this->assertSame(LocalTime::todayDate()->startOfWeek()->toDateString(), $series[7]['start']);
    }

    public function test_only_approved_complete_attendance_counts_in_the_right_week(): void
    {
        $monday = LocalTime::todayDate()->startOfWeek();
        $this->punch($monday->toDateString(), 'approved', 8);
        $this->punch($monday->copy()->addDay()->toDateString(), 'approved', 4);
        $this->punch($monday->copy()->subWeek()->toDateString(), 'approved', 6);
        $this->punch($monday->copy()->addDays(2)->toDateString(), 'pending', 8);   // not approved: not counted
        $this->punch($monday->copy()->subWeeks(20)->toDateString(), 'approved', 8); // too old: not in the window

        $series = ChartDataService::weeklyHours([$this->dep->id]);

        $this->assertSame(12.0, $series[7]['hours']);
        $this->assertSame(6.0, $series[6]['hours']);
        $this->assertSame(18.0, array_sum(array_column($series, 'hours')));
        $this->assertSame([], array_filter(ChartDataService::weeklyHours([]), fn ($p) => $p['hours'] > 0));
    }

    public function test_coordinator_dean_and_supervisor_each_get_the_series_for_their_own_scope(): void
    {
        $this->punch(LocalTime::todayDate()->startOfWeek()->toDateString(), 'approved', 8);

        foreach ([['coordinator@internova.test', 'coordinator'], ['dean@internova.test', 'dean'], ['supervisor@internova.test', 'supervisor']] as [$email, $prefix]) {
            Sanctum::actingAs(User::where('email', $email)->firstOrFail());
            $json = $this->getJson("/api/{$prefix}/charts")->assertOk()->json('hours_trend');
            $this->assertCount(8, $json, $prefix);
            $this->assertSame(8.0, (float) $json[7]['hours'], $prefix);
        }
    }

    public function test_a_stranger_gets_nothing_from_another_roles_chart_endpoint(): void
    {
        Sanctum::actingAs(User::where('email', 'supervisor@internova.test')->firstOrFail());
        $this->getJson('/api/coordinator/charts')->assertForbidden();
        $this->getJson('/api/dean/charts')->assertForbidden();
    }

    public function test_monthly_revenue_has_six_months_and_counts_only_paid_money(): void
    {
        $series = ChartDataService::monthlyRevenue();
        $this->assertCount(6, $series);
        $this->assertSame(0.0, array_sum(array_column($series, 'amount')));

        $sub = \App\Models\SchoolSubscription::firstOrFail();
        $base = ['school_id' => $sub->school_id, 'subscription_id' => $sub->id, 'payment_method' => 'bank', 'payment_type' => 'initial', 'new_plan_id' => $sub->plan_id];
        PaymentTransaction::forceCreate($base + ['amount' => 1500, 'status' => 'paid', 'paid_at' => now()]);
        PaymentTransaction::forceCreate($base + ['amount' => 900, 'status' => 'pending']);

        $series = ChartDataService::monthlyRevenue();
        $this->assertSame(1500.0, $series[5]['amount']);

        Sanctum::actingAs(User::where('email', 'superadmin@internova.test')->firstOrFail());
        $this->assertCount(6, $this->getJson('/api/superadmin/revenue')->assertOk()->json('monthly'));
    }
}
