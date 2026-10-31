<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // A file in task_proofs is either a proof the intern uploads or an attachment the supervisor adds to the task.
        Schema::table('task_proofs', function (Blueprint $table) {
            $table->string('kind', 12)->default('proof')->after('uploaded_by')->index();
        });

        // The time of day of the deadline (Manila time); the date stays in due_date.
        Schema::table('tasks', function (Blueprint $table) {
            $table->time('due_time')->nullable()->after('due_date');
        });
    }

    public function down(): void
    {
        Schema::table('tasks', fn (Blueprint $table) => $table->dropColumn('due_time'));
        Schema::table('task_proofs', function (Blueprint $table) {
            $table->dropIndex(['kind']);
            $table->dropColumn('kind');
        });
    }
};
