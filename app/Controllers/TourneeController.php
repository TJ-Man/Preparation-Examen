<?php

namespace App\Controllers;

use App\Models\TourneModel;
use Flight;

class TourneeController
{
    public function getForm(): void
    {
        Flight::render('formTournee');
    }
}
