<?php
namespace App\Controllers;

use App\Models\UserModel;
use Flight;
class AuthController {

    public static function home() {
        Flight::render('accueil', [], 'content');
        Flight::render('layout');
    }

}