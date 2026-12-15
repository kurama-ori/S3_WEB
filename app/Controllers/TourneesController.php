<?php
namespace App\Controllers;

use App\Models\TourneesModel;

use Flight;
class TourneesController {
    public static function tournees() {
        $model = new TourneesModel(Flight::db());
        Flight::render('tournees', ['l' => $model->findAllLivreur(),'m' => $model->findAllMoto(),'z' => $model->findAllZone() ,'d' => $model->findAllDepot()]);    
    }

    public static function insert(): void {
        $req = Flight::request()->data;
        $id_moto = $req->moto;
        $id_livreur = $req->livreur ;
        $id_depot = $req->depot ;
        $id_zone = $req->zone ;
        $date_debut = $req->date_debut ;
        $date_fin = $req->date_fin ;
        $distance_km = $req->distance ;
        $recette = $req->recette ;
        $carburant = $req->carburant ;
        $model = new TourneesModel(Flight::db());
        $model->inserer_tournee($id_moto,$id_livreur,$id_depot,$id_zone,$date_debut,$date_fin,$distance_km,$recette,$carburant);
        Flight::redirect('/');
    }
}