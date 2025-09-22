<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::table('verse_days', function (Blueprint $table) {
            $table->string('morning_author')->nullable()->after('morning_reference');
            $table->string('evening_author')->nullable()->after('evening_reference');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('verse_days', function (Blueprint $table) {
            $table->dropColumn(['morning_author', 'evening_author']);
        });
    }
};
