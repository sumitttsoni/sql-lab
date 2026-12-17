USE canteen_db;

START TRANSACTION;

INSERT INTO orders (item_id, quantity, order_date)
VALUES (2, 3, CURDATE());

INSERT INTO orders (item_id, quantity, order_date)
VALUES (3, 1, CURDATE());

SAVEPOINT two_orders;

-- Mistake: 500 plates
INSERT INTO orders (item_id, quantity, order_date)
VALUES (4, 500, CURDATE());

ROLLBACK TO two_orders;

COMMIT;

SELECT * FROM orders;