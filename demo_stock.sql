-- Дополнительная тестовая партия для страницы ДЗ 7, только на чистой копии ДЗ 2.
-- Случайная выборка без повторений из 2..20 зафиксирована для сверки с HTML.
-- В seed у каждого из этих предложений уже есть один свободный ключ.
BEGIN;
WITH sample(game_id,stock) AS (
 VALUES (1,18),(3,4),(5,3),(7,14),(14,12),(29,10),(34,13)
)
INSERT INTO game_keys(game_id,key_value)
SELECT game_id,'HSTORE-DEMO-07-'||game_id||'-'||n
FROM sample CROSS JOIN LATERAL generate_series(2,stock) AS n
ON CONFLICT (key_value) DO NOTHING;
COMMIT;
