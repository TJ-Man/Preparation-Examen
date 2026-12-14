<?php

namespace app\Controllers;

use app\models\MotoModel;
use Flight;
use flight\Engine;

class MotoController
{
    protected Engine $app;

    public function __construct(Engine $app)
    {
        $this->app = $app;
    }

    public function home()
    {
        $motoModel = new MotoModel(Flight::db());
        $moto = $motoModel->getMoto() ?: [];

        $data = [
            'id' => $moto['id'] ?? null,
            'matriculation' => $moto['matriculation'] ?? '',
        ];

        Flight::render('welcome', $data);
    }
}