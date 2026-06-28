<?php
// helpers/CSRF.php
function csrf_token() {
    if (session_status() === PHP_SESSION_NONE) session_start();
    if (empty($_SESSION['_csrf_token'])) {
        $_SESSION['_csrf_token'] = bin2hex(random_bytes(32));
    }
    return $_SESSION['_csrf_token'];
}

function csrf_field() {
    $token = csrf_token();
    return "<input type=\"hidden\" name=\"_csrf\" value=\"$token\">";
}
