<?php
namespace App\Controllers;

use App\Models\EtudiantModel;
use Flight;

class EtudiantController
{
    public function index(): void
    {
        $model = new EtudiantModel(Flight::db());
        Flight::render('liste', ['etudiants' => $model->findAll()]);
    }
    

    // Flight transmet les paramètres d'URL sous forme de chaîne
    public function show(string $id): void
    {
        $model = new EtudiantModel(Flight::db());
        $etudiant = $model->find((int) $id);
        if ($etudiant === null) {
            Flight::notFound();
            return;
        }
        Flight::render('fiche', ['e' => $etudiant]);
    }
    public function inserer(): void
    {
        $nom = trim($_POST['nom'] ?? '');
        $prenom = trim($_POST['prenom'] ?? '');
        $email = trim($_POST['email'] ?? '');
        $promo = trim($_POST['promo'] ?? '');
        if ($nom === '' || $prenom === '' || $email === '' || $promo === '') {
            Flight::redirect('/insertion');
            return;
        }
        $model = new EtudiantModel(Flight::db());
        $model->save($nom, $prenom, $email, $promo);

        Flight::redirect('/');
    }
    public function suppression():void{
        $id = $_GET['id'];
        $model = new EtudiantModel(Flight::db());
        $model->supprimer($id);
        Flight::redirect('/');

    }
    public function pageUpdate():void{
        $id = $_GET['id'];
        $model = new EtudiantModel(Flight::db());
        $etudiant = $model->find($id);
        Flight::render('update', ['etudiants' => $etudiant]);

    }
    public function update(){
        $id = (int) ($_POST['id'] ?? 0);
        $nom = trim($_POST['nom'] ?? '');
        $prenom = trim($_POST['prenom'] ?? '');
        $email = trim($_POST['email'] ?? '');
        $promo = trim($_POST['promo'] ?? '');
        if ($nom === '' || $prenom === '' || $email === '' || $promo === '') {
            Flight::redirect('/update');
            return;
        }
        $model = new EtudiantModel(Flight::db());
        $model->modifier($id,$nom, $prenom, $email, $promo);

        Flight::redirect('/');

    }
}
