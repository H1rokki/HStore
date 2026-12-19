SELECT date_trunc('month',o.created_at)::date AS month,g.title,
       sum(i.quantity) AS copies,sum(i.quantity*i.unit_price) AS revenue_rub
FROM orders o JOIN order_items i USING(order_id) JOIN games g USING(game_id)
WHERE o.created_at >= TIMESTAMP '2026-03-10 14:25'
  AND o.created_at < TIMESTAMP '2026-03-20 14:05'
  AND o.status='Выполнен'
  AND EXISTS (SELECT 1 FROM payments p WHERE p.order_id=o.order_id
              AND p.status='Успешно' AND p.amount=o.total_amount)
GROUP BY date_trunc('month',o.created_at)::date,g.title
HAVING sum(i.quantity)>=2
ORDER BY month,copies DESC,g.title;

SELECT order_id,created_at,TIMESTAMP '2026-03-21' - (created_at + interval '24 hours') AS overdue
FROM orders o
WHERE status='Ожидает оплаты' AND created_at + interval '24 hours' < TIMESTAMP '2026-03-21'
  AND NOT EXISTS (SELECT 1 FROM payments p WHERE p.order_id=o.order_id
                  AND p.status='Успешно' AND p.payment_date<=TIMESTAMP '2026-03-21')
ORDER BY overdue DESC,order_id;

SELECT created_at AS event_at,'Заказ' AS event_type,order_id,order_id AS event_id FROM orders
UNION ALL
SELECT payment_date,'Платёж',order_id,payment_id FROM payments
ORDER BY event_at,event_type,event_id;
