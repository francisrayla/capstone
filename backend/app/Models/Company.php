<?php

namespace App\Models;

use App\Support\LocalTime;
use Illuminate\Database\Eloquent\Model;

class Company extends Model
{
    protected $fillable = ['school_id', 'company_code', 'company_name', 'address', 'contact_email', 'contact_number', 'latitude', 'longitude', 'allowed_radius_meters', 'location_set_by', 'location_set_at', 'attendance_mode', 'work_start', 'work_end', 'late_grace_minutes', 'status'];

    // The radius a pin gets when its supervisor does not choose one (metres), and the allowed range.
    public const DEFAULT_RADIUS_M = 200;
    public const MIN_RADIUS_M = 50;
    public const MAX_RADIUS_M = 1000;

    protected $casts = [
        'latitude' => 'float',
        'longitude' => 'float',
        'location_set_at' => 'datetime',
    ];

    // A scheduled day loses the lunch hour when it is longer than 5 hours; with no schedule a day counts the standard 8 hours.
    public const LUNCH_BREAK_HOURS = 1;

    /** The working hours the supervisors set ("08:00"), or null while none are set. */
    public function scheduleStart(): ?string
    {
        return $this->work_start ? substr($this->work_start, 0, 5) : null;
    }

    public function scheduleEnd(): ?string
    {
        return $this->work_end ? substr($this->work_end, 0, 5) : null;
    }

    public function hasSchedule(): bool
    {
        return $this->scheduleStart() !== null && $this->scheduleEnd() !== null;
    }

    /** Working hours in one day: the schedule without the lunch hour, or the standard 8 hours when there is no schedule. */
    public function hoursPerDay(): float
    {
        if (!$this->hasSchedule()) {
            return (float) Attendance::WORKDAY_HOURS;
        }
        [$sh, $sm] = array_map('intval', explode(':', $this->scheduleStart()));
        [$eh, $em] = array_map('intval', explode(':', $this->scheduleEnd()));
        $hours = (($eh * 60 + $em) - ($sh * 60 + $sm)) / 60;
        if ($hours > 5) {
            $hours -= self::LUNCH_BREAK_HOURS;
        }

        return max(1.0, round($hours, 2));
    }

    /** The grace period the supervisor set, in minutes: used after the start (late) and after the end (cutoff and auto time out). */
    public function graceMinutes(): int
    {
        return (int) ($this->late_grace_minutes ?? 10);
    }

    /** The moment the working day ends on the given local date (Manila), as a UTC instant; null without a schedule. */
    public function scheduledEndOn(string $localDate): ?\Illuminate\Support\Carbon
    {
        if (!$this->hasSchedule()) {
            return null;
        }

        return \Illuminate\Support\Carbon::parse("{$localDate} {$this->scheduleEnd()}:00", LocalTime::tz())->utc();
    }

    /**
     * True once the working day of the moment's own local date is over, grace period included. The time of day is
     * all that counts, so it also answers for an offline entry that is being sent later. False while the company has
     * no schedule.
     */
    public function isPastClosing(\DateTimeInterface|string|null $moment): bool
    {
        $local = LocalTime::of($moment);
        $end = $local ? $this->scheduledEndOn($local->format('Y-m-d')) : null;

        return $end !== null && $local->gt($end->copy()->addMinutes($this->graceMinutes())->setTimezone($local->getTimezone()));
    }

    /**
     * Minutes after the scheduled start when this clock-in is past the start plus the grace period, else null.
     * Null as well while the company has no schedule.
     */
    public function lateMinutesFor(\DateTimeInterface|string|null $clockIn): ?int
    {
        $local = $this->scheduleStart() ? LocalTime::of($clockIn) : null;
        if (!$local) {
            return null;
        }
        [$sh, $sm] = array_map('intval', explode(':', $this->scheduleStart()));
        $late = ($local->hour * 60 + $local->minute) - ($sh * 60 + $sm);

        return $late > (int) $this->late_grace_minutes ? $late : null;
    }

    /** The working hours as every screen shows them. */
    public function schedulePayload(): array
    {
        $label = fn (?string $t) => $t ? \Illuminate\Support\Carbon::createFromFormat('H:i', $t)->format('g:i A') : null;

        return [
            'schedule_set' => $this->hasSchedule(),
            'work_start' => $this->scheduleStart(),
            'work_end' => $this->scheduleEnd(),
            'work_start_label' => $label($this->scheduleStart()),
            'work_end_label' => $label($this->scheduleEnd()),
            'late_grace_minutes' => (int) ($this->late_grace_minutes ?? 10),
            'late_after_label' => $this->hasSchedule()
                ? \Illuminate\Support\Carbon::createFromFormat('H:i', $this->scheduleStart())->addMinutes((int) ($this->late_grace_minutes ?? 10))->format('g:i A')
                : null,
            'hours_per_day' => $this->hoursPerDay(),
        ];
    }

    /** True when the company's supervisors have put its pin on the map. */
    public function hasLocation(): bool
    {
        return $this->latitude !== null && $this->longitude !== null;
    }

    public function locationSetter()
    {
        return $this->belongsTo(User::class, 'location_set_by');
    }

    /**
     * The map pin as every screen shows it. Only a supervisor of the company can change it; the coordinator and
     * the Dean see it read-only. `set_by`/`set_at` are null for a pin that was seeded rather than set by a person.
     */
    public function locationPayload(): array
    {
        $set = $this->hasLocation();

        return [
            'location_set' => $set,
            'latitude' => $set ? $this->latitude : null,
            'longitude' => $set ? $this->longitude : null,
            'allowed_radius_meters' => $set ? ($this->allowed_radius_meters ?: self::DEFAULT_RADIUS_M) : null,
            'location_set_by' => $set ? $this->locationSetter?->name : null,
            'location_set_at' => $set ? $this->location_set_at?->toIso8601String() : null,
            'location_set_date' => $set ? $this->location_set_at?->local()?->format('M d, Y') : null,
            'location_set_at_label' => $set ? $this->location_set_at?->local()?->format('M d, Y h:i A') : null,
        ];
    }

    public function deployments()
    {
        return $this->hasMany(InternshipDeployment::class);
    }

    public function supervisorProfiles()
    {
        return $this->hasMany(SupervisorProfile::class);
    }

    /**
     * Supervisors whose account is active. Every one of them is responsible
     * for every intern deployed here (no per-intern assignment any more).
     * Eager-load with `company.activeSupervisorProfiles.user`.
     */
    public function activeSupervisorProfiles()
    {
        return $this->hasMany(SupervisorProfile::class)
            ->whereHas('user', fn ($q) => $q->where('status', 'active'));
    }
}
