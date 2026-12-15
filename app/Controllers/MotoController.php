<?php

namespace app\Controllers;

use app\models\MotoModel;
use app\models\PanneModel;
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
    public function liste_moto(): void
    {
        $model = new MotoModel(Flight::db());
        Flight::render('panne', ['motos' => $model->findAll()]);
    }
    public function inserer_panne(){
        $id = $_POST['moto'];
        $date_debut = $_POST['debut'];
        $date_fin = $_POST['fin'];
        $model = new PanneModel(Flight::db());
        $model->save($id, $date_debut,$date_fin);
        Flight::redirect('/panne');
    }
}