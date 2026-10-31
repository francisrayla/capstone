<?php

namespace App\Services;

use App\Models\Attendance;
use App\Models\PaymentTransaction;
use App\Support\LocalTime;
use Illuminate\Support\Carbon;

/**
 * Small time series for the dashboard charts. Each returns oldest first, one point per period with zeros filled
 * in, so a chart never has gaps. Hours follow the same rule as everywhere else: only approved attendance with a
 * time in and a time out counts.
 */
class ChartDataService
{
    /**
     * Approved hours rendered per week (weeks start on Monday, Manila time) by the interns of the given deployments.
     *
     * @return array<int, array{label: string, start: string, hours: float}>
     */
    public static function weeklyHours(array $deploymentIds, int $weeks = 8): array
    {
        $thisMonday = LocalTime::todayDate()->copy()->startOfWeek(Carbon::MONDAY);
        $from = $thisMonday->copy()->subWeeks($weeks - 1);

        $byWeek = [];
        for ($i = 0; $i < $weeks; $i++) {
            $byWeek[$from->copy()->addWeeks($i)->toDateString()] = 0.0;
        }

        if ($deploymentIds !== []) {
            Attendance::whereIn('deployment_id', $deploymentIds)
                ->where('status', 'approved')
                ->whereNotNull('clock_in')
                ->whereNotNull('clock_out')
                ->whereDate('attendance_date', '>=', $from->toDateString())
                ->get(['attendance_date', 'clock_in', 'clock_out'])
                ->each(function (Attendance $a) use (&$byWeek) {
                    $key = Carbon::parse($a->attendance_date)->startOfWeek(Carbon::MONDAY)->toDateString();
                    if (array_key_exists($key, $byWeek)) {
                        $byWeek[$key] += max(0, Carbon::parse($a->clock_in)->diffInMinutes(Carbon::parse($a->clock_out))) / 60;
                    }
                });
        }

        $out = [];
        foreach ($byWeek as $start => $hours) {
            $out[] = ['label' => Carbon::parse($start)->format('M j'), 'start' => $start, 'hours' => round($hours, 1)];
        }

        return $out;
    }

    /**
     * Money actually paid per month for the last `$months` months (Manila months), from paid payment transactions.
     *
     * @return array<int, array{label: string, month: string, amount: float}>
     */
    public static function monthlyRevenue(int $months = 6): array
    {
        $first = LocalTime::now()->copy()->startOfMonth()->subMonths($months - 1);

        $byMonth = [];
        for ($i = 0; $i < $months; $i++) {
            $byMonth[$first->copy()->addMonths($i)->format('Y-m')] = 0.0;
        }

        PaymentTransaction::where('status', 'paid')->get()->each(function (PaymentTransaction $t) use (&$byMonth) {
            $when = ($t->paid_at ?? $t->updated_at)?->copy();
            if (!$when) {
                return;
            }
            $key = LocalTime::format($when, 'Y-m');
            if (array_key_exists($key, $byMonth)) {
                $byMonth[$key] += (float) $t->amount;
            }
        });

        $out = [];
        foreach ($byMonth as $month => $amount) {
            $out[] = ['label' => Carbon::createFromFormat('Y-m-d', $month . '-01')->format('M'), 'month' => $month, 'amount' => round($amount, 2)];
        }

        return $out;
    }
}
