<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // The Terms and Conditions and the Privacy Notice as the Super Admin edits them. No row = the page shows
        // the text that ships with the app.
        Schema::create('legal_documents', function (Blueprint $table) {
            $table->id();
            $table->string('slug', 20)->unique(); // terms | privacy
            $table->longText('content');
            $table->string('version', 20);
            $table->foreignId('updated_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('legal_documents');
    }
};
