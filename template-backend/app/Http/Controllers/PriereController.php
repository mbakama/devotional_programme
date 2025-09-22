<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Priere;
use Illuminate\Support\Facades\Validator;

class PriereController extends Controller
{
    public function index()
    {
        $data = Priere::all();

        return response()->json([
            "content"=>$data,
            "code"=>200,
            "message"=>"Information des prieres"
        ]);
    }

    public function store(Request $request)
{
    $validator = Validator::make($request->all(), [
        'title' => 'required|string|max:255',
        'content' => 'required|string',
        'user_id' => 'required|exists:users,id',
        'status' => 'required|boolean',
        'is_public' => 'required|boolean',
    ]);

    if ($validator->fails()) {
        return response()->json($validator->errors(), 422);
    }

    $priere = Priere::create($validator->validated());

    return response()->json([
        'message' => 'Priere created successfully',
        'priere' => $priere,
        'code'=>201
    ], 201);
}


    public function show($id)
{
    $priere = Priere::find($id);

    if (!$priere) {
        return response()->json([
            'message' => 'Prière non trouvée',
            'data' => null
        ], 404);
    }

    return response()->json([
        'message' => 'Prière récupérée avec succès',
        'content' => $priere,
        'code'=>200
    ], 200);
}


    public function update(Request $request, $id)
{
    $priere = Priere::find($id);

    if (!$priere) {
        return response()->json([
            'message' => 'Prière non trouvée',
            'data' => null
        ], 404);
    }

    // Validation
    $validated = $request->validate([
        'title' => 'sometimes|required|string|max:255',
        'content' => 'sometimes|required|string',
        'user_id' => 'sometimes|required|exists:users,id',
        'status' => 'sometimes|required|boolean',
        'is_public' => 'sometimes|required|boolean',
    ]);

    $priere->update($validated);

    return response()->json([
        'message' => 'Prière mise à jour avec succès',
        'content' => $priere,
        'code'=>200
    ], 200);
}

    public function destroy($id)
{
    $priere = Priere::find($id);

    if (!$priere) {
        return response()->json([
            'message' => 'Prière non trouvée',
            'data' => null
        ], 404);
    }

    $priere->delete();

    return response()->json([
        'message' => 'Prière supprimée avec succès',
        'data' => $priere
    ], 200);
}

}
