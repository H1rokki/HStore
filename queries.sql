-- 1. Каталог: 20 игр по две платформы. Сначала предложения с большим остатком.
-- При равенстве сортируем по ID. В тестовой базе доступны 24 из 40 предложений.
SELECT g.game_id, g.title, g.platform, g.price, count(k.key_id) AS stock,
       CASE WHEN count(k.key_id)>0 THEN 'В наличии' ELSE 'Нет ключей' END AS availability
FROM games g LEFT JOIN game_keys k ON k.game_id=g.game_id AND k.status='Доступен'
WHERE g.is_active
GROUP BY g.game_id
ORDER BY stock DESC, g.game_id
LIMIT 40;

-- 2. Поиск активных игр. %war% и Steam дадут обе God of War.
-- Для второй проверки заменить на %hill% и PlayStation, ожидаются Silent Hill 2 и Silent Hill f.
SELECT game_id,title,platform,price FROM games
WHERE title ILIKE '%war%' AND platform='Steam' AND is_active
ORDER BY title,game_id;

-- 3. Список всех заказов. До первого успешного платежа дата равна NULL.
-- Все статусы, без фильтра по дате. В выполненных заказах ожидаем нулевой остаток, в ожидающих полную сумму.
SELECT o.order_id,c.last_name,o.status,p.paid_at,
       CASE WHEN o.status='Отменён' THEN 'Отменён'
            WHEN p.paid_at IS NULL THEN 'Нет оплаты'
            WHEN p.paid < o.total_amount THEN 'Частичная' ELSE 'Получена' END AS payment,
       CASE WHEN o.status='Отменён' THEN 0
            ELSE greatest(o.total_amount-COALESCE(p.paid,0),0) END AS due
FROM orders o JOIN customers c USING(customer_id)
LEFT JOIN (SELECT order_id,min(payment_date) AS paid_at,sum(amount) AS paid
           FROM payments WHERE status='Успешно' GROUP BY order_id) p USING(order_id)
ORDER BY o.created_at,o.order_id;
