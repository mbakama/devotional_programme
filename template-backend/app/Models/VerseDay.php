<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class VerseDay extends Model
{
    use HasFactory;

    /**
     * Les attributs qui sont assignables en masse.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'date',
        'title',
        'month_name',
        'month_number',
        'day_number',
        'morning_verse',
        'morning_reference',
        'morning_author',
        'evening_verse',
        'evening_reference',
        'evening_author',
    ];

    /**
     * Les attributs qui doivent être convertis.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'date' => 'date',
        'month_number' => 'integer',
        'day_number' => 'integer',
    ];

    /**
     * Règles de validation pour la création/mise à jour d'un verset du jour
     *
     * @return array
     */
    public static function rules()
    {
        return [
            'date' => 'required|date',
            'title' => 'required|string|max:255',
            'month_name' => 'required|string|max:100',
            'month_number' => 'required|integer|between:1,12',
            'day_number' => 'required|integer|between:1,31',
            'morning_verse' => 'required|string',
            'morning_reference' => 'required|string|max:255',
            'morning_author' => 'required|string|max:255',
            'evening_verse' => 'required|string',
            'evening_reference' => 'required|string|max:255',
            'evening_author' => 'required|string|max:255',
        ];
    }
}
