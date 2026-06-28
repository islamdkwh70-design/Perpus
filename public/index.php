<?php
// Front controller - public/index.php
require_once __DIR__ . '/../vendor/autoload.php';
require_once __DIR__ . '/../config/app.php';
require_once __DIR__ . '/../config/database.php';

use App\Controllers\AuthController;

// Simple router using ?url
$url = $_GET['url'] ?? '';
if ($url === '' || $url === 'home') {
    echo (new AuthController())->loginForm();
    exit;
}

// Basic routing (example)
switch ($url) {
    case 'login':
        echo (new AuthController())->login();
        break;
    default:
        http_response_code(404);
        echo '404 Not Found';
}
