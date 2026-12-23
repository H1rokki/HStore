-- psql, тестовая база ДЗ 2. Выделяем номер заранее для проверки до BEGIN.
\set ON_ERROR_STOP on
SELECT nextval('orders_order_id_seq') AS oid \gset
\echo Заказ :oid
SELECT order_id,customer_id,status,total_amount FROM orders WHERE order_id=:oid;
SELECT order_id,game_id,quantity,unit_price FROM order_items WHERE order_id=:oid ORDER BY game_id;
SELECT game_id,status,count(*) AS keys FROM game_keys WHERE game_id IN (1,3) GROUP BY game_id,status ORDER BY game_id,status;
BEGIN;
INSERT INTO orders(order_id,customer_id,employee_id,total_amount)
VALUES (:oid,2,2,0);
SELECT order_id,customer_id,status,total_amount FROM orders WHERE order_id=:oid;
-- Только здесь ожидается отказ FK. Следующая команда уходит в тот же сеанс.
\set ON_ERROR_STOP off
INSERT INTO order_items(order_id,game_id,quantity,unit_price) VALUES (:oid,-1,1,999);
ROLLBACK;
\set ON_ERROR_STOP on
SELECT order_id,customer_id,status,total_amount FROM orders WHERE order_id=:oid;
SELECT order_id,game_id,quantity,unit_price FROM order_items WHERE order_id=:oid ORDER BY game_id;
SELECT game_id,status,count(*) AS keys FROM game_keys WHERE game_id IN (1,3) GROUP BY game_id,status ORDER BY game_id,status;
