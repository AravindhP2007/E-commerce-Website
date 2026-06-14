<?php
require_once 'db.php';

if (!isset($_SESSION['admin_id'])) {
    echo json_encode(['status' => 'error', 'message' => 'Unauthorized']);
    exit;
}

try {
    $db = getDB();

    $products = $db->query("SELECT COUNT(*) FROM products")->fetchColumn();
    $users = $db->query("SELECT COUNT(*) FROM users")->fetchColumn();
    $cartItems = $db->query("SELECT COALESCE(SUM(quantity), 0) FROM cart")->fetchColumn();
    $contacts = $db->query("SELECT COUNT(*) FROM contacts")->fetchColumn();
    $totalOrders = $db->query("SELECT COUNT(*) FROM orders")->fetchColumn();
    $revenue = $db->query("SELECT COALESCE(SUM(total), 0) FROM orders WHERE status = 'delivered'")->fetchColumn();
    $pendingOrders = $db->query("SELECT COUNT(*) FROM orders WHERE status = 'pending'")->fetchColumn();

    echo json_encode([
        'status' => 'success',
        'total_products' => intval($products),
        'total_users' => intval($users),
        'total_cart_items' => intval($cartItems),
        'total_contacts' => intval($contacts),
        'total_orders' => intval($totalOrders),
        'total_revenue' => floatval($revenue),
        'pending_orders' => intval($pendingOrders)
    ]);
} catch (PDOException $e) {
    echo json_encode(['status' => 'error', 'message' => $e->getMessage()]);
}
?>
