-- Совместимость с предыдущей инструкцией ДЗ 7. Все ключи уже созданы в seed.sql.
-- Повторный запуск только показывает остатки.
SELECT count(*) AS total,
       count(*) FILTER (WHERE status='Продан') AS issued,
       count(*) FILTER (WHERE status='Доступен') AS available,
       count(DISTINCT game_id) FILTER (WHERE status='Доступен') AS offers_in_stock
FROM game_keys;
