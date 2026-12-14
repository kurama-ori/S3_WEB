<?php

use App\Controllers\AuthController;
use App\Middlewares\AuthMiddleware;

Flight::route('GET /', [AuthController::class, 'home']);