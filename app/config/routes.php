<?php
use app\Controllers\MotoController;


// Publiques
Flight::route('GET /',   [MotoController::class, 'home']);
