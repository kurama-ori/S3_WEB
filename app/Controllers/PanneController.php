<?php
namespace App\Controllers;

use App\Models\PanneModel;

use Flight;
class PanneController {
    public static function pannes() {
        $model = new PanneModel(Flight::db());
        Flight::render('panne', ['m' => $model->findAllMoto()]);    
    }

    public static function insert_panne(): void {
        $req = Flight::request()->data;
        $id_moto = $req->moto ;
        $date_debut = $req->date_debut ;
        $date_fin = $req->date_fin ;
        $description = $req->description ;
        $model = new PanneModel(Flight::db());
        $model->inserer_pannes($id_moto,$date_debut,$date_fin,$description);
        Flight::redirect('/pannes');
    }
}