DROP DATABASE IF EXISTS canteen_db;
CREATE DATABASE canteen_db;
USE canteen_db;

CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(50) NOT NULL,
    price DECIMAL(8,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);

INSERT INTO menu_items (item_id, item_name, price, stock) VALUES
(1, 'Tea', 10, 100),
(2, 'Samosa', 15, 60),
(3, 'Vada Pav', 25, 50),
(4, 'Poha', 30, 40),
(5, 'Cheese Sandwich', 50, 30),
(6, 'Masala Dosa', 80, 20);

SELECT * FROM menu_items;