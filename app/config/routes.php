<?php
use app\Controllers\MotoController;
use App\Controllers\TourneeController;

// Publiques
Flight::route('GET /',   [MotoController::class, 'home']);
Flight::route('GET /formTournee', [TourneeController::class, 'getForm']);
