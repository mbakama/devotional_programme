<?php

namespace App\Http\Controllers;

use App\Models\VerseDay;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class VerseDayController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $verseDays = VerseDay::orderBy('date', 'desc')->paginate(10);
        return response()->json($verseDays);
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        try {
            $validator = Validator::make($request->all(), VerseDay::rules());
            
            if ($validator->fails()) {
                return response()->json([
                    'message' => 'Validation échouée',
                    'errors' => $validator->errors()
                ], 422);
            }

            $verseDay = VerseDay::create($validator->validated());

            return response()->json([
                'message' => 'Verset du jour créé avec succès',
                'data' => $verseDay
            ], 201);
            
        } catch (\Exception $e) {
            return response()->json([
                'message' => 'Erreur lors de la création du verset',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Display the specified resource.
     */
    public function show(VerseDay $verseDay)
    {
        return response()->json($verseDay);
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(VerseDay $verseDay)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, VerseDay $verseDay)
    {
        $validated = $request->validate(VerseDay::rules());
        
        $verseDay->update($validated);
        
        return response()->json([
            'message' => 'Verset du jour mis à jour avec succès',
            'data' => $verseDay
        ]);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(VerseDay $verseDay)
    {
        $verseDay->delete();
        
        return response()->json([
            'message' => 'Verset du jour supprimé avec succès'
        ]);
    }

    /**
     * Récupère le verset du jour selon l'heure actuelle (matin ou soir)
     */
    public function getDailyVerse()
    {
        $today = Carbon::now()->toDateString();
        $currentHour = (int) Carbon::now()->format('H');
        
        // Déterminer si c'est le matin (avant 13h) ou le soir (après 13h)
        $isMorning = $currentHour < 13;
        
        $verseDay = VerseDay::whereDate('date', $today)->first();
        
        if (!$verseDay) {
            return response()->json([
                'message' => 'Aucun verset trouvé pour aujourd\'hui',
                'data' => null
            ], 404);
        }
        
        // Formater la date en français (ex: "Ven. 19 sep 2025")
        $formattedDate = Carbon::parse($verseDay->date)->locale('fr_FR')->isoFormat('ddd D MMM YYYY');
        
        $response = [
            'date' => $verseDay->date,
            'formatted_date' => ucfirst($formattedDate), // Met la première lettre en majuscule
            'title' => $verseDay->title,
            'is_morning' => $isMorning,
            'verse' => $isMorning ? $verseDay->morning_verse : $verseDay->evening_verse,
            'reference' => $isMorning ? $verseDay->morning_reference : $verseDay->evening_reference,
            'author' => $isMorning ? $verseDay->morning_author : $verseDay->evening_author,
            'period' => $isMorning ? 'matin' : 'soir'
        ];
        
        return response()->json([
            'message' => 'Verset du ' . ($isMorning ? 'matin' : 'soir') . ' récupéré avec succès',
            'data' => $response
        ]);
    }
}
