<?php

use App\Controllers\AuthController;
use App\Middlewares\AuthMiddleware;
use App\Controllers\TestController;


Flight::route('GET /', [AuthController::class, 'home']);
Flight::route('GET /test-db', [TestController::class, 'testDb']);
