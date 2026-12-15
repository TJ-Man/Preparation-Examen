<?php
use app\Controllers\MotoController;
use App\Controllers\TourneeController;

// Publiques
Flight::route('GET /',   [MotoController::class, 'home']);

//INSERTION TOURNEE
Flight::route('GET /formTournee', [TourneeController::class, 'getForm']);

//SAISIE DE PANNE 
Flight::route('GET /panne',   [MotoController::class, 'liste_moto']);
Flight::route('POST /inserer_panne',   [MotoController::class, 'inserer_panne']);
