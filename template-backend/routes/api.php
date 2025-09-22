<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\PriereController;
use App\Http\Controllers\ProgrammeController;
use App\Http\Controllers\UsersController;
use App\Http\Controllers\VerseDayController;
/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});


Route::get('users', [UsersController::class, 'index']);
Route::post('users', [UsersController::class, 'store']);
Route::get('users/{id}', [UsersController::class, 'show']);
Route::put('users/{id}', [UsersController::class, 'update']);
Route::delete('users/{id}', [UsersController::class, 'destroy']);

// Routes pour les versets du jour
Route::get('verse-days', [VerseDayController::class, 'index']);
Route::post('verse-days-create', [VerseDayController::class, 'store']);
Route::get('verse-days/{verseDay}', [VerseDayController::class, 'show']);
Route::put('verse-days/{verseDay}', [VerseDayController::class, 'update']);
Route::delete('verse-days/{verseDay}', [VerseDayController::class, 'destroy']);

// Récupérer le verset du jour selon l'heure actuelle
Route::get('verse-days/today/current', [VerseDayController::class, 'getDailyVerse']);


Route::get('programmes', [ProgrammeController::class, 'index']);
Route::post('programmes', [ProgrammeController::class, 'store']);
Route::get('programmes/{id}', [ProgrammeController::class, 'show']);
Route::put('programmes/{id}', [ProgrammeController::class, 'update']);
Route::delete('programmes/{id}', [ProgrammeController::class, 'destroy']);
Route::get('event/next',[ProgrammeController::class, 'getDailyProgramme']);


Route::get('prieres', [PriereController::class, 'index']);
Route::post('prieres', [PriereController::class, 'store']);
Route::get('prieres/{id}', [PriereController::class, 'show']);
Route::put('prieres/{id}', [PriereController::class, 'update']);
Route::delete('prieres/{id}', [PriereController::class, 'destroy']);




