<?php 
$config = require __DIR__ . '/config.php';

$pdo = new PDO(
    $config['db_dsn'],
    $config['db_user'],
    $config['db_password'],
    [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION
    ]
);