CREATE DATABASE IF NOT EXISTS ecommerce_m5 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ecommerce_m5;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    description VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO categories(name) VALUES
('Electrónica'),
('Accesorios'),
('Hogar'),
('Gaming');

INSERT INTO products(name, description, price, stock, category_id) VALUES
('Mouse inalámbrico', 'Mouse ergonómico con conexión Bluetooth', 19.90, 35, 2),
('Teclado mecánico', 'Teclado RGB con switches blue', 59.90, 18, 4),
('Monitor 24 pulgadas', 'Monitor Full HD ideal para oficina y estudio', 139.90, 12, 1),
('Audífonos over-ear', 'Audífonos con cancelación de ruido', 79.90, 22, 2),
('Lámpara smart', 'Lámpara LED controlable desde app', 29.90, 16, 3);
