<?php

namespace App\Http\Controllers;

use App\Models\Programme;

use Carbon\Carbon;
use Illuminate\Support\Facades\Validator;
use Illuminate\Http\Request;

class ProgrammeController extends Controller
{
    public function index()
    {
        $data = Programme::all();

        return response()->json(["content"=>$data,"message"=>"Programmes chargés avec succès", "code"=>200]);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'titre' => 'required|string|max:255',
            'description' => 'required|string',
            'date_debut' => 'required|date_format:d/m/Y',
            'date_fin' => 'required|date_format:d/m/Y|after_or_equal:date_debut',
            'heure_debut' => 'required|date_format:H:i',
            'heure_fin' => 'required|date_format:H:i|after_or_equal:heure_debut',
            'lieu' => 'required|string|max:255',
            'createur_id' => 'required|exists:users,id',
            'est_actif' => 'required|boolean',
            'prieres' => 'array',
            'prieres.*' => 'exists:prieres,id'
        ]);
    
        if($validator->fails()){
            return response()->json(['errors' => $validator->errors()], 422);
        }
    
        $validated = $validator->validated();
    
        // Convertir les dates
        $validated['date_debut'] = Carbon::createFromFormat('d/m/Y', $validated['date_debut'])->format('Y-m-d');
        $validated['date_fin'] = Carbon::createFromFormat('d/m/Y', $validated['date_fin'])->format('Y-m-d');
        
        // Les heures sont déjà au bon format H:i, pas besoin de conversion
        // Elles seront automatiquement incluses dans $validated
    
        // Créer le programme
        $programme = Programme::create($validated);
    
        // Attacher les prières (many-to-many)
        if (!empty($validated['prieres'])) {
             $priereIds = collect($request->prieres)->pluck('id')->all();
             $programme->prieres()->sync($priereIds);
        }
    
        return response()->json([
            "message" => "Programme créé avec succès",
            "programme" => $programme->load('prieres')
        ], 201);
    }
    

    public function show($id)
    {
        $data = Programme::find($id);

        return response()->json(["message"=>"Programme chargé avec succès", "content"=>$data, "code"=>200]);
    }

    public function update(Request $request, $id)
    {
        $data = Programme::find($id);

        $validator = Validator::make($request->all(), [
            'titre' => 'required|string|max:255',
            'description' => 'required|string',
            'date_debut' => 'required|date_format:d/m/Y',
            'date_fin' => 'required|date_format:d/m/Y|after_or_equal:date_debut',
            'heure_debut' => 'required|date_format:H:i',
            'heure_fin' => 'required|date_format:H:i|after_or_equal:heure_debut',
            'lieu' => 'required|string|max:255',
            'createur_id' => 'required|exists:users,id',
            'est_actif' => 'required|boolean',
        ]);

        if($validator->fails()){
            return response()->json(['errors' => $validator->errors()], 422);
        }

        $validated = $validator->validated();

        // Convertir les dates (même logique que store)
        $validated['date_debut'] = Carbon::createFromFormat('d/m/Y', $validated['date_debut'])->format('Y-m-d');
        $validated['date_fin'] = Carbon::createFromFormat('d/m/Y', $validated['date_fin'])->format('Y-m-d');
        
        // Les heures sont déjà au bon format H:i, pas besoin de conversion

        $data->update($validated);

        return response()->json(["message"=>"Programme mis à jour avec succès", "code"=>200]);
    }

    public function destroy($id)
    {
        $data = Programme::find($id);
        $data->delete();

        return response()->json(["message"=>"Programme supprimé avec succès", "code"=>200]);
    }

    /**
     * Récupérer le prochain programme ou les programmes du jour
     */
    public function getDailyProgramme()
    {
        $today = Carbon::today();
        $now = Carbon::now();

        // Vérifier s'il y a des programmes aujourd'hui
        $todayPrograms = Programme::where('est_actif', true)
            ->whereDate('date_debut', $today)
            ->orderBy('date_debut', 'asc')
            ->get();

        if ($todayPrograms->isNotEmpty()) {
            // Il y a des programmes aujourd'hui
            $programs = $todayPrograms->map(function ($programme) {
                // Si les heures sont null, utiliser des valeurs par défaut ou extraire de date_debut/date_fin
                $timeStart = $programme->heure_debut ?? '00:00';
                $timeEnd = $programme->heure_fin ?? '23:59';
                
                // Si les heures sont null, essayer d'extraire des dates complètes
                if (!$programme->heure_debut && $programme->date_debut) {
                    $timeStart = $programme->date_debut->format('H:i');
                }
                if (!$programme->heure_fin && $programme->date_fin) {
                    $timeEnd = $programme->date_fin->format('H:i');
                }
                
                return [
                    'id' => $programme->id,
                    'title' => $programme->titre,
                    'date' => $programme->date_debut->format('Y-m-d'),
                    'time_start' => $timeStart,
                    'time_end' => $timeEnd,
                    'time' => $timeStart . ' - ' . $timeEnd,
                    'location' => $programme->lieu,
                    'description' => $programme->description
                ];
            });

            return response()->json([
                'status' => 'success',
                'today' => true,
                'data' => $programs->toArray()
            ]);
        }

        // Pas de programmes aujourd'hui, chercher le prochain programme
        $nextProgram = Programme::where('est_actif', true)
            ->where('date_debut', '>', $now)
            ->orderBy('date_debut', 'asc')
            ->first();

        if (!$nextProgram) {
            return response()->json([
                'message' => 'Aucun programme trouvé',
                'data' => null
            ], 404);
        }

        // Si les heures sont null, utiliser des valeurs par défaut ou extraire de date_debut/date_fin
        $timeStart = $nextProgram->heure_debut ?? '00:00';
        $timeEnd = $nextProgram->heure_fin ?? '23:59';
        
        // Si les heures sont null, essayer d'extraire des dates complètes
        if (!$nextProgram->heure_debut && $nextProgram->date_debut) {
            $timeStart = $nextProgram->date_debut->format('H:i');
        }
        if (!$nextProgram->heure_fin && $nextProgram->date_fin) {
            $timeEnd = $nextProgram->date_fin->format('H:i');
        }
        
        $programData = [
            'id' => $nextProgram->id,
            'title' => $nextProgram->titre,
            'date' => $nextProgram->date_debut->format('Y-m-d'),
            'time_start' => $timeStart,
            'time_end' => $timeEnd,
            'time' => $timeStart . ' - ' . $timeEnd,
            'location' => $nextProgram->lieu,
            'description' => $nextProgram->description
        ];

        return response()->json([
            'status' => 'success',
            'today' => false,
            'data' => [$programData]
        ]);
    }
}
