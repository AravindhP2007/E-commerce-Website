<?php
require_once 'db.php';

try {
    $db = getDB();
    $stmt = $db->query("SELECT * FROM products ORDER BY created_at DESC");
    $products = $stmt->fetchAll();
    echo json_encode(['status' => 'success', 'products' => $products]);
} catch (PDOException $e) {
    echo json_encode(['status' => 'error', 'message' => $e->getMessage()]);
}
?>
