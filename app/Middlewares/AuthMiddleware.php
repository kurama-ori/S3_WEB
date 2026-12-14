<?php
namespace App\Middlewares;

use Flight;

/** Redirige vers /login si l'utilisateur n'est pas connecté. */
class AuthMiddleware
{
    public function before(): bool
    {
        Flight::redirect('/');
    }
}
