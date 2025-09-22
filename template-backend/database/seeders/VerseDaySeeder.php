<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class VerseDaySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        \App\Models\VerseDay::create([
            'date' => now(),
            'title' => '4 MAI - 7 Jamal (Beauté - 3ème mois)',
            'month_name' => 'Jamal',
            'month_number' => 3,
            'day_number' => 7,
            'morning_verse' => 'Ayant créé le monde et tout ce qui y vit et s\'y meut, Dieu a voulu conférer à l\'homme, en privilège unique, par l\'opération directe de sa volonté libre et souveraine, la capacité de le connaître et de l\'aimer - capacité qui doit être vue comme l\'impulsion génératrice et l\'intention première et fondamentale de la création de l\'univers [...] À la réalité essentielle de chaque chose créée, Il a conféré la lumière d\'un de ses noms, et de chacune d\'elles Il a fait le siège d\'un de ses attributs. Mais sur la réalité de l\'homme, Il a concentré l\'éclat de tous ses noms et attributs et l\'a fait le miroir de sa propre personne. Seul entre toutes choses créées, l\'homme a été choisi comme objet d\'une faveur aussi grande et d\'une bonté aussi durable.',
            'morning_reference' => 'Extraits des Écrits de Baha\'u\'llah, 1990, p. 44-45, n°27:02',
            'morning_author' => 'Baha\'u\'llah',
            'evening_verse' => 'Mais ces énergies dont l\'Étoile du matin de la bonté divine et la Source de la direction divine ont doté la réalité de l\'homme ne sont en lui que latentes, comme est latente la flamme dans la bougie et comme les rayons de la lumière sont en puissance dans la lampe. L\'éclat de ces énergies peut être obscurci par les désirs terrestres comme la lumière du soleil peut être cachée sous la poussière et les impuretés qui recouvrent le miroir. Ni la lampe ni la bougie ne peuvent s\'allumer d\'elles-mêmes, et le miroir ne saurait davantage, par ses propres moyens, se débarrasser de ses souillures. Il est clair et évident que, si on ne l\'allume pas, la lampe n\'éclairera pas et que, jusqu\'à ce que soit enlevée la poussière qui le recouvre, le miroir ne pourra représenter l\'image du soleil non plus que refléter sa lumière et sa gloire.',
            'evening_reference' => 'Extraits des écrits de Baha\'u\'llah, 1990, p. 45; n°27:03',
            'evening_author' => 'Baha\'u\'llah',
        ]);
    }
}
