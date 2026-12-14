<?php
namespace App\Controllers;

use Flight;
use PDO;
use PDOException;

class TestController
{
    public function testDb(): void
    {
        try {
            $db = Flight::db();
            $nom = $db->query('SELECT DATABASE()')->fetchColumn();
            $tables = $db->query('SHOW TABLES')->fetchAll(PDO::FETCH_COLUMN);

            echo "Connexion OK<br>";
            echo "Base : $nom<br>";
            echo "Tables : " . implode(', ', $tables);
        } catch (PDOException $e) {
            echo "Échec : " . $e->getMessage();
        }
    }
}