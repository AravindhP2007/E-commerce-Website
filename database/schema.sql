-- CREATE DATABASE IF NOT EXISTS mobile_repair_parts;
-- USE mobile_repair_parts;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    image VARCHAR(255) DEFAULT 'default.png',
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE contacts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    location VARCHAR(255) NOT NULL,
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    address TEXT NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

INSERT INTO categories (name) VALUES
('Batteries'),
('Speakers'),
('Displays'),
('Charging Ports'),
('Tempered Glass'),
('Cases & Covers'),
('Earphone Jacks'),
('Power Buttons');

INSERT INTO products (name, category, price, image, description) VALUES
('Samsung Galaxy S21 Battery', 'Batteries', 1200.00, 'battery1.jpg', 'Original 4000mAh battery for Samsung Galaxy S21'),
('iPhone 13 Battery', 'Batteries', 1500.00, 'battery2.jpg', 'High capacity 3095mAh battery for iPhone 13'),
('OnePlus 9 Battery', 'Batteries', 1100.00, 'battery3.jpg', '4500mAh battery for OnePlus 9 series'),
('JBL Speaker for Mobile', 'Speakers', 450.00, 'speaker1.jpg', 'High quality replacement speaker for JBL phones'),
('iPhone 12 Speaker', 'Speakers', 550.00, 'speaker2.jpg', 'Original iPhone 12 loudspeaker module'),
('Samsung Galaxy Speaker', 'Speakers', 400.00, 'speaker3.jpg', 'Replacement speaker for Samsung Galaxy series'),
('Samsung Galaxy S22 Display', 'Displays', 3500.00, 'display1.jpg', '6.1 inch AMOLED display for Samsung Galaxy S22'),
('iPhone 14 Display', 'Displays', 4500.00, 'display2.jpg', '6.1 inch OLED display for iPhone 14'),
('OnePlus 10 Display', 'Displays', 3200.00, 'display3.jpg', 'Fluid AMOLED display for OnePlus 10 Pro'),
('Type C Charging Port', 'Charging Ports', 350.00, 'charger1.jpg', 'USB Type-C charging port for Android phones'),
('iPhone Lightning Port', 'Charging Ports', 400.00, 'charger2.jpg', 'Original Lightning charging port for iPhone'),
('Micro USB Charging Port', 'Charging Ports', 250.00, 'charger3.jpg', 'Micro USB charging port for older models'),
('iPhone 14 Tempered Glass', 'Tempered Glass', 199.00, 'glass1.jpg', '9H hardness tempered glass for iPhone 14'),
('Samsung S22 Tempered Glass', 'Tempered Glass', 249.00, 'glass2.jpg', 'Edge to edge protection for Samsung S22'),
('Hard Back Cover - iPhone', 'Cases & Covers', 299.00, 'case1.jpg', 'Shock proof hard back cover for iPhone'),
('Silicone Case - Samsung', 'Cases & Covers', 249.00, 'case2.jpg', 'Soft silicone case for Samsung Galaxy series'),
('Earphone Jack Module', 'Earphone Jacks', 180.00, 'jack1.jpg', '3.5mm earphone jack replacement module'),
('iPhone Earphone Jack Flex', 'Earphone Jacks', 220.00, 'jack2.jpg', 'Flex cable with earphone jack for iPhone'),
('Power Button Flex Cable', 'Power Buttons', 150.00, 'button1.jpg', 'Power button flex cable for Android phones'),
('iPhone Volume Button Flex', 'Power Buttons', 200.00, 'button2.jpg', 'Volume and power button flex for iPhone');

-- Password: Admin123 (bcrypt hash)
INSERT INTO admins (username, email, password) VALUES
('admin', 'aravindhpoobalan2007@gmail.com', '$2y$12$5Qka513RiY.10AEqCViO9.wrzk9bZ2XgDtesc2UpY3XBTIMPW.4XW');
