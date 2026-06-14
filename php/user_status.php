<?php
session_start();

$response = ['logged_in' => false];

if (isset($_SESSION['user_id']) && $_SESSION['user_type'] === 'user') {
    $response['logged_in'] = true;
    $response['name'] = $_SESSION['user_name'];
    $response['email'] = $_SESSION['user_email'];
}

echo json_encode($response);
?>
