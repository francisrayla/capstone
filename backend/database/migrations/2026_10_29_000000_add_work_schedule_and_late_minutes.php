<?php

use App\Models\InternshipDeployment;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // The company's own working hours: supervisors set them, interns later than the start (plus the grace) are late.
        Schema::table('companies', function (Blueprint $table) {
            $table->time('work_start')->nullable()->after('attendance_mode');
            $table->time('work_end')->nullable()->after('work_start');
            $table->unsignedSmallInteger('late_grace_minutes')->default(10)->after('work_end');
        });

        // Minutes after the scheduled start, kept on the record so a later schedule change does not rewrite history.
        Schema::table('attendances', function (Blueprint $table) {
            $table->unsignedSmallInteger('late_minutes')->nullable()->after('clock_in_odd_hours');
        });

        // The end date is computed from the start date and the required hours; give old rows one too.
        InternshipDeployment::with('company')
            ->whereNull('end_date')->whereNotNull('start_date')->where('required_hours', '>', 0)
            ->each(function (InternshipDeployment $d) {
                $d->forceFill(['end_date' => $d->computeEndDate()])->saveQuietly();
            });
    }

    public function down(): void
    {
        Schema::table('attendances', fn (Blueprint $table) => $table->dropColumn('late_minutes'));
        Schema::table('companies', fn (Blueprint $table) => $table->dropColumn(['work_start', 'work_end', 'late_grace_minutes']));
    }
};
