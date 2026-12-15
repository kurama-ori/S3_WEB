<?php
namespace App\Models;
use PDO;
class PanneModel{
    public function __construct(private PDO $db) {}

    public function findAllMoto(): array {
        return $this->db->query(
            'SELECT * FROM moto'
        )->fetchAll(PDO::FETCH_ASSOC);
    }

    public function inserer_pannes($id_moto,$date_debut,$date_fin,$description): void {  
        $st = $this->db->prepare('INSERT INTO panne (id_moto,date_debut,date_fin,description) VALUES (?,?,?,?)');
        $st->execute([$id_moto,$date_debut,$date_fin,$description]);
    }
}

