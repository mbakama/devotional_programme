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
        Schema::create('verse_days', function (Blueprint $table) {
            $table->id();
            $table->date('date');
            $table->string('title');
            $table->string('month_name');
            $table->integer('month_number');
            $table->integer('day_number');
            $table->text('morning_verse');
            $table->string('morning_reference');
            $table->text('evening_verse');
            $table->string('evening_reference');
            $table->timestamps();
            
            // Index pour les recherches par date
            $table->index('date');
            $table->index(['month_number', 'day_number']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('verse_days');
    }
};
