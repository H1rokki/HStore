\set ON_ERROR_STOP on
-- Запуск из папки с CSV на свежей базе после seed.sql.
SELECT game_id, title, platform FROM games WHERE game_id IN (1, 3, 5, -1) ORDER BY game_id;
SELECT count(*) AS before_import FROM game_price_history;
\copy game_price_history(game_id,price,changed_at) FROM 'prices.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
SELECT count(*) AS after_import FROM game_price_history;
SELECT game_id, price, changed_at FROM game_price_history
ORDER BY price_history_id DESC LIMIT 3;

-- Вторая строка данных содержит ссылку на игру, которая отсутсвует
\set ON_ERROR_STOP off
\copy game_price_history(game_id,price,changed_at) FROM 'invalid.csv' WITH (FORMAT csv, HEADER MATCH, ENCODING 'UTF8')
\set ON_ERROR_STOP on
SELECT count(*) AS after_failed_import FROM game_price_history;

-- Отчёт 1 из reports.sql. Временное представление живёт до конца сеанса.
CREATE TEMP VIEW sales_report AS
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
SELECT * FROM sales_report ORDER BY month, copies DESC, title;
\copy (SELECT * FROM sales_report ORDER BY month, copies DESC, title) TO 'sales.csv' WITH (FORMAT csv, HEADER, ENCODING 'UTF8')
