-- psql, тестовая база ДЗ 2. Выделяем номер заранее для проверки до BEGIN.
\set ON_ERROR_STOP on
SELECT nextval('orders_order_id_seq') AS oid \gset
\echo Заказ :oid
SELECT order_id,customer_id,status,total_amount FROM orders WHERE order_id=:oid;
SELECT order_id,game_id,quantity,unit_price FROM order_items WHERE order_id=:oid ORDER BY game_id;
SELECT game_id,status,order_item_id FROM game_keys WHERE game_id IN (1,3) ORDER BY key_id;
BEGIN;
INSERT INTO orders(order_id,customer_id,employee_id,total_amount)
VALUES (:oid,1,2,0);
-- Проверка запаса без выдачи ключей. При нехватке прерываем всю операцию.
DO $$
BEGIN
 IF (SELECT count(DISTINCT g.game_id) FROM games g JOIN game_keys k USING(game_id)
     WHERE g.game_id IN (1,3) AND g.is_active AND k.status='Доступен') <> 2 THEN
   RAISE EXCEPTION 'Недостаточно ключей';
 END IF;
END $$;
INSERT INTO order_items(order_id,game_id,quantity,unit_price)
SELECT :oid,game_id,1,price FROM games WHERE game_id IN (1,3) ORDER BY game_id;
UPDATE orders SET total_amount=(
 SELECT sum(quantity*unit_price) FROM order_items WHERE order_id=:oid
) WHERE order_id=:oid;
COMMIT;
SELECT order_id,customer_id,status,total_amount FROM orders WHERE order_id=:oid;
SELECT order_id,game_id,quantity,unit_price FROM order_items WHERE order_id=:oid ORDER BY game_id;
SELECT game_id,status,order_item_id FROM game_keys WHERE game_id IN (1,3) ORDER BY key_id;
