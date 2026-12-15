<?php
namespace App\Models;
use PDO;
class TourneesModel{
    public function __construct(private PDO $db) {}

    public function findAllMoto(): array {
        return $this->db->query(
            'SELECT * FROM moto'
        )->fetchAll(PDO::FETCH_ASSOC);
    }
    public function findAllLivreur(): array {
        return $this->db->query(
            'SELECT * FROM livreur'
        )->fetchAll(PDO::FETCH_ASSOC);
    }

    public function findAllZone(): array {
        return $this->db->query(
            'SELECT * FROM zone'
        )->fetchAll(PDO::FETCH_ASSOC);
    }

    public function findAllDepot(): array {
        return $this->db->query(
            'SELECT * FROM depot'
        )->fetchAll(PDO::FETCH_ASSOC);
    }

    public function inserer_tournee($id_moto,$id_livreur,$id_depot,$id_zone,$date_debut,$date_fin,$distance_km,$recette,$carburant): void { 
        $st = $this->db->prepare('INSERT INTO tournee (id_moto,id_livreur,id_depot,id_zone,date_debut,date_fin,distance_km,recette,carburant) VALUES (?,?,?,?,?,?,?,?,?)');
        $st->execute([$id_moto,$id_livreur,$id_depot,$id_zone,$date_debut,$date_fin,$distance_km,$recette,$carburant]);
    }
}

