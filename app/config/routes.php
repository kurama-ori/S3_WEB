<?php

use App\Controllers\AuthController;
use App\Middlewares\AuthMiddleware;
use App\Controllers\TestController;
use App\Controllers\TourneesController;
use App\Controllers\PanneController;


Flight::route('GET /', [AuthController::class, 'home']);
Flight::route('GET /test-db', [TestController::class, 'testDb']);
Flight::route('GET /tournees', [TourneesController::class, 'tournees']);
Flight::route('POST /tournee_insert', [TourneesController::class, 'insert']);
Flight::route('GET /pannes ', [PanneController::class, 'pannes']);
Flight::route('POST /insert_panne', [PanneController::class, 'insert_panne']);