<?php
// config/app.php
if (file_exists(__DIR__.'/.env')) {
    $dotenv = Dotenv\Dotenv::createImmutable(__DIR__);
    $dotenv->load();
}

define('APP_NAME', getenv('APP_NAME') ?: 'SIPERPUS AI');
define('BASE_URL', getenv('BASE_URL') ?: '/');
