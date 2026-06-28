<?php
namespace App\Controllers;

class AuthController {
    public function loginForm() {
        ob_start();
        require __DIR__ . '/../../views/auth/login.php';
        return ob_get_clean();
    }

    public function login() {
        // simple placeholder for processing login - to be implemented
        return json_encode(['status' => 'ok', 'message' => 'Implement login logic']);
    }
}
