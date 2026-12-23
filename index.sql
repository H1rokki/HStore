-- Только на копии базы. Данные и индекс удаляются при откате.
BEGIN;
INSERT INTO games(title, platform, price)
SELECT 'Benchmark ' || n, 'Epic Games', 500
FROM generate_series(1, 50000) AS n;
ANALYZE games;

SELECT platform, count(*) FROM games GROUP BY platform ORDER BY platform;
SELECT indexdef FROM pg_indexes WHERE schemaname='public' AND tablename='games' ORDER BY indexname;

-- Поиск из queries.sql до создания индекса.
EXPLAIN (ANALYZE, BUFFERS)
SELECT game_id,title,platform,price FROM games
WHERE title ILIKE '%war%' AND platform='Steam' AND is_active
ORDER BY title,game_id;

CREATE INDEX games_platform_idx ON games(platform);

-- Те же параметры и данные после создания индекса.
EXPLAIN (ANALYZE, BUFFERS)
SELECT game_id,title,platform,price FROM games
WHERE title ILIKE '%war%' AND platform='Steam' AND is_active
ORDER BY title,game_id;

ROLLBACK;
SELECT count(*) AS games_after_rollback FROM games;
SELECT to_regclass('public.games_platform_idx') IS NULL AS index_removed;
