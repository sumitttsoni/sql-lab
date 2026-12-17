USE canteen_db;

-- Scenario 1: successful order
-- ChatGPT expected: stock goes from 20 to 18
-- MySQL actual:
SELECT item_id, item_name, stock FROM menu_items WHERE item_id = 1;
CALL place_order(1, 2);
SELECT item_id, item_name, stock FROM menu_items WHERE item_id = 1;

-- Scenario 2: multiple orders
-- ChatGPT expected: stock goes from 20 to 15
-- MySQL actual:
CALL place_order(1, 3);
CALL place_order(1, 2);
SELECT item_id, stock FROM menu_items WHERE item_id = 1;

-- Scenario 3: invalid item is rolled back
-- ChatGPT expected: 'Order failed', order count stays 0
-- MySQL actual:
SELECT COUNT(*) AS before_orders FROM orders WHERE item_id = 999;
CALL place_order(999, 2);
SELECT COUNT(*) AS after_orders FROM orders WHERE item_id = 999;