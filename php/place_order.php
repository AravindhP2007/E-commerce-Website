<?php
require_once 'db.php';

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['status' => 'error', 'message' => 'Please login first']);
    exit;
}

$user_id = $_SESSION['user_id'];
$full_name = trim($_POST['full_name'] ?? '');
$phone = trim($_POST['phone'] ?? '');
$address = trim($_POST['address'] ?? '');

if (empty($full_name) || empty($phone) || empty($address)) {
    echo json_encode(['status' => 'error', 'message' => 'Please fill in all delivery details']);
    exit;
}

try {
    $db = getDB();

    $stmt = $db->prepare("
        SELECT c.quantity, c.id as cart_id, p.id, p.name, p.price
        FROM cart c
        JOIN products p ON c.product_id = p.id
        WHERE c.user_id = ?
    ");
    $stmt->execute([$user_id]);
    $items = $stmt->fetchAll();

    if (empty($items)) {
        echo json_encode(['status' => 'error', 'message' => 'Cart is empty']);
        exit;
    }

    $total = 0;
    foreach ($items as $item) {
        $total += $item['price'] * $item['quantity'];
    }

    $db->beginTransaction();

    $orderStmt = $db->prepare("INSERT INTO orders (user_id, full_name, phone, address, total, status) VALUES (?, ?, ?, ?, ?, 'pending')");
    $orderStmt->execute([$user_id, $full_name, $phone, $address, $total]);
    $orderId = $db->lastInsertId();

    $itemStmt = $db->prepare("INSERT INTO order_items (order_id, product_id, product_name, price, quantity) VALUES (?, ?, ?, ?, ?)");
    $clearCartStmt = $db->prepare("DELETE FROM cart WHERE user_id = ?");

    foreach ($items as $item) {
        $itemStmt->execute([$orderId, $item['id'], $item['name'], $item['price'], $item['quantity']]);
    }

    $clearCartStmt->execute([$user_id]);

    $db->commit();

    echo json_encode(['status' => 'success', 'message' => 'Order placed successfully!', 'order_id' => $orderId]);
} catch (PDOException $e) {
    $db->rollBack();
    echo json_encode(['status' => 'error', 'message' => 'Database error: ' . $e->getMessage()]);
}
?>
