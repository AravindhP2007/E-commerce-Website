<?php
require_once 'db.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name = trim($_POST['name']);
    $phone = trim($_POST['phone']);
    $location = trim($_POST['location']);

    if (empty($name) || empty($phone) || empty($location)) {
        echo json_encode(['status' => 'error', 'message' => 'All fields are required']);
        exit;
    }

    try {
        $db = getDB();
        $stmt = $db->prepare("INSERT INTO contacts (name, phone, location) VALUES (?, ?, ?)");
        $stmt->execute([$name, $phone, $location]);
        echo json_encode(['status' => 'success', 'message' => 'Thank you! We will contact you soon.']);
    } catch (PDOException $e) {
        echo json_encode(['status' => 'error', 'message' => 'Database error: ' . $e->getMessage()]);
    }
}
?>
