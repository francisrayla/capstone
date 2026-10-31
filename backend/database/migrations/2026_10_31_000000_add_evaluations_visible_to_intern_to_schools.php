<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /** The coordinator decides whether interns can read their own evaluations (default: yes, as before). */
    public function up(): void
    {
        Schema::table('schools', function (Blueprint $table) {
            $table->boolean('evaluations_visible_to_intern')->default(true)->after('is_suspended');
        });
    }

    public function down(): void
    {
        Schema::table('schools', function (Blueprint $table) {
            $table->dropColumn('evaluations_visible_to_intern');
        });
    }
};
