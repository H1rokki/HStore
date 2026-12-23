-- На чистой базе после seed.sql. Первая выборка показывает склад.
WITH receipts AS (
    SELECT game_id, sum(quantity) AS received FROM delivery_items GROUP BY game_id
)
SELECT g.game_id, g.title, g.platform,
       count(*) FILTER (WHERE k.key_value LIKE 'HSTORE-TEST-OPEN-%') AS opening,
       coalesce(r.received,0) AS received,
       count(*) FILTER (WHERE k.status='Продан') AS issued,
       count(*) FILTER (WHERE k.status='Доступен') AS available,
       count(k.key_id) FILTER (WHERE k.key_value LIKE 'HSTORE-TEST-DEL-%')
         - coalesce(r.received,0) AS difference
FROM games g LEFT JOIN receipts r USING(game_id)
LEFT JOIN game_keys k USING(game_id)
GROUP BY g.game_id,r.received ORDER BY g.game_id;

-- Далее ожидаются пустые выборки. Проверяем каждую копию каждой поставки.
WITH expected AS (
    SELECT i.game_id, 'HSTORE-TEST-DEL-' || i.delivery_item_id || '-' || n AS key_value,
           d.delivery_date
    FROM delivery_items i JOIN deliveries d USING(delivery_id)
    CROSS JOIN LATERAL generate_series(1,i.quantity) AS n
)
SELECT e.game_id AS expected_id,k.game_id AS actual_id,key_value FROM expected e
FULL JOIN (SELECT * FROM game_keys WHERE key_value LIKE 'HSTORE-TEST-DEL-%') k USING(game_id,key_value)
LEFT JOIN order_items oi ON oi.order_item_id=k.order_item_id
LEFT JOIN orders o ON o.order_id=oi.order_id
WHERE e.key_value IS NULL OR k.key_id IS NULL OR e.delivery_date>o.created_at;

-- Заказы, суммы, оплата и выдача.
SELECT o.order_id FROM orders o
WHERE o.total_amount IS DISTINCT FROM
      (SELECT sum(i.quantity*i.unit_price) FROM order_items i WHERE i.order_id=o.order_id)
   OR (o.status IN ('Оплачен','Выполнен')) IS DISTINCT FROM
      EXISTS (SELECT 1 FROM payments p WHERE p.order_id=o.order_id
              AND p.status='Успешно' AND p.amount=o.total_amount)
   OR EXISTS (SELECT 1 FROM payments p WHERE p.order_id=o.order_id AND p.payment_date<o.created_at);

SELECT i.order_item_id FROM order_items i JOIN orders o USING(order_id)
LEFT JOIN game_keys k USING(order_item_id,game_id)
GROUP BY i.order_item_id,o.status
HAVING count(k.key_id) <> CASE WHEN o.status='Выполнен' THEN i.quantity ELSE 0 END;

-- На момент оформления хватало ключей. Неоплаченные заказы склад не резервируют.
SELECT i.order_item_id FROM order_items i JOIN orders o USING(order_id)
WHERE i.quantity >
    (SELECT count(*) FROM game_keys k WHERE k.game_id=i.game_id AND k.key_value LIKE 'HSTORE-TEST-OPEN-%')
  + (SELECT coalesce(sum(di.quantity),0) FROM delivery_items di JOIN deliveries d USING(delivery_id)
     WHERE di.game_id=i.game_id AND d.delivery_date<=o.created_at)
  - (SELECT coalesce(sum(j.quantity),0) FROM order_items j JOIN orders prev USING(order_id)
     WHERE j.game_id=i.game_id AND prev.status='Выполнен' AND prev.created_at<o.created_at);
