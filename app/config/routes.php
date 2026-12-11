<?php
use App\Controllers\AuthController;
use App\Controllers\EtudiantController;
use App\Middlewares\AuthMiddleware;

// Publiques
Flight::route('GET /login',   [AuthController::class, 'showLogin']);
Flight::route('POST /login',  [AuthController::class, 'login']);
Flight::route('GET /logout',  [AuthController::class, 'logout']);
Flight::route('GET /insertion', function () {
    Flight::render('insertion'); // affiche app/views/insertion.php
});


// Protégées (connexion requise)
Flight::group('', function () {
    Flight::route('GET /',                      [EtudiantController::class, 'index']);
    Flight::route('GET /etudiant/@id:[0-9]+',   [EtudiantController::class, 'show']);
    Flight::route('POST /',                      [EtudiantController::class, 'inserer']);
    Flight::route('GET /suppression', [EtudiantController::class, 'suppression']);
    Flight::route('GET /update', [EtudiantController::class, 'pageUpdate']);
    Flight::route('POST /modifier', [EtudiantController::class, 'update']);

}, [new AuthMiddleware()]);
