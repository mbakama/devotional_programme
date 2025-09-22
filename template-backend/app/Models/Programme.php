<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Programme extends Model
{
    use HasFactory;

    protected $fillable = [
        'titre',
        'description',
        'date_debut',
        'date_fin',
        'heure_debut',
        'heure_fin',
        'lieu',
        'createur_id',
        'est_actif'
    ];

    protected $casts = [
        'date_debut' => 'datetime',
        'date_fin' => 'datetime',
        'est_actif' => 'boolean'
    ];

    public function createur()
    {
        return $this->belongsTo(User::class, 'createur_id');
    }

    public function prieres()
    {
        return $this->belongsToMany(Priere::class, 'programme_priere');
    }
}
