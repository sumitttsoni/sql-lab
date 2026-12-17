USE canteen_db;

DROP PROCEDURE IF EXISTS show_item_status;

DELIMITER $$
CREATE PROCEDURE show_item_status(IN p_item_id INT)
BEGIN
    DECLARE v_stock INT;

    SELECT stock INTO v_stock
    FROM menu_items
    WHERE item_id = p_item_id;

    IF v_stock = 0 THEN
        SELECT 'Out of stock' AS status;
    ELSEIF v_stock < 20 THEN
        SELECT 'Low stock' AS status;
    ELSE
        SELECT 'In stock' AS status;
    END IF;
END $$
DELIMITER ;

UPDATE menu_items SET stock = 0 WHERE item_id = 1;
UPDATE menu_items SET stock = 10 WHERE item_id = 2;
UPDATE menu_items SET stock = 50 WHERE item_id = 3;

CALL show_item_status(1);
CALL show_item_status(2);
CALL show_item_status(3);
DROP PROCEDURE IF EXISTS restock_all;

DELIMITER $$
CREATE PROCEDURE restock_all(IN p_amount INT)
BEGIN
    DECLARE v_id INT DEFAULT 1;

    WHILE v_id <= 6 DO
        UPDATE menu_items
        SET stock = stock + p_amount
        WHERE item_id = v_id;

        SET v_id = v_id + 1;
    END WHILE;
END $$
DELIMITER ;

CALL restock_all(25);
SELECT * FROM menu_items;

DROP PROCEDURE IF EXISTS inventory_value;

DELIMITER $$
CREATE PROCEDURE inventory_value(OUT p_total DECIMAL(10,2))
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_price DECIMAL(8,2);
    DECLARE v_stock INT;

    DECLARE item_cursor CURSOR FOR
        SELECT price, stock FROM menu_items;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    SET p_total = 0;
    OPEN item_cursor;

    item_loop: LOOP
        FETCH item_cursor INTO v_price, v_stock;
        IF v_done = 1 THEN
            LEAVE item_loop;
        END IF;
        SET p_total = p_total + v_price * v_stock;
    END LOOP item_loop;

    CLOSE item_cursor;
END $$
DELIMITER ;

CALL inventory_value(@total);
SELECT @total;
SELECT SUM(price * stock) AS check_total FROM menu_items;

DROP PROCEDURE IF EXISTS place_order;

DELIMITER $$
CREATE PROCEDURE place_order(IN p_item_id INT, IN p_qty INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Order failed' AS message;
    END;

    START TRANSACTION;

    INSERT INTO orders (item_id, quantity, order_date)
    VALUES (p_item_id, p_qty, CURDATE());

    UPDATE menu_items
    SET stock = stock - p_qty
    WHERE item_id = p_item_id;

    COMMIT;
END $$
DELIMITER ;

CALL place_order(1, 2);
SELECT * FROM menu_items;

CALL place_order(99, 2);
SELECT * FROM menu_items;