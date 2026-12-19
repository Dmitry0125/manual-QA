-- SQL-проверки целостности данных и транзакций для Warehouse WMS (PostgreSQL)

-- 1. Проверка отсутствия отрицательных остатков в ячейках склада (защита от оверселлинга)
SELECT
    p.sku,
    p.name,
    wz.zone_name,
    c.cell_code,
    sb.quantity
FROM stock_balances sb
JOIN products p ON sb.product_id = p.id
JOIN cells c ON sb.cell_id = c.id
JOIN warehouse_zones wz ON c.zone_id = wz.id
WHERE sb.quantity < 0;


-- 2. Проверка корректности работы фонового воркера (TTL):
-- не должно оставаться активных резервов (status = 'active') с истекшим сроком действия (expires_at < NOW())
SELECT
    sr.id AS reservation_id,
    sr.order_id,
    o.status AS order_status,
    sr.status AS reservation_status,
    sr.reserved_quantity,
    sr.expires_at,
    NOW() AS current_db_time
FROM stock_reservations sr
JOIN orders o ON sr.order_id = o.id
WHERE sr.status = 'active'
  AND sr.expires_at < NOW();


-- 3. Сверка количества товара в заказе (order_items) с суммой зарезервированных позиций по ячейкам (stock_reservations)
-- Для заказов в статусе 'pending_payment' или 'paid' суммы должны совпадать
SELECT
    o.id AS order_id,
    o.status AS order_status,
    oi.product_id,
    oi.quantity AS ordered_qty,
    COALESCE(SUM(sr.reserved_quantity), 0) AS reserved_qty
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
LEFT JOIN stock_reservations sr
    ON sr.order_id = o.id
    AND sr.product_id = oi.product_id
    AND sr.status IN ('active', 'committed')
WHERE o.status IN ('pending_payment', 'paid')
GROUP BY o.id, o.status, oi.product_id, oi.quantity
HAVING oi.quantity <> COALESCE(SUM(sr.reserved_quantity), 0);


-- 4. Проверка консистентности статусов заказа и его резервов:
-- если заказ оплачен ('paid'), все его резервы должны быть подтверждены ('committed'),
-- если заказ истек или отменен ('expired', 'cancelled'), активных резервов быть не должно
SELECT
    o.id AS order_id,
    o.status AS order_status,
    sr.id AS reservation_id,
    sr.status AS reservation_status
FROM orders o
JOIN stock_reservations sr ON o.id = sr.order_id
WHERE (o.status = 'paid' AND sr.status <> 'committed')
   OR (o.status IN ('expired', 'cancelled') AND sr.status <> 'freed');


-- 5. Сводный запрос для ручной сверки доступных остатков в UI и БД по конкретному артикулу (SKU)
SELECT
    p.id AS product_id,
    p.sku,
    p.name,
    COALESCE(SUM(sb.quantity), 0) AS total_available_in_cells,
    COALESCE((
        SELECT SUM(sr.reserved_quantity)
        FROM stock_reservations sr
        WHERE sr.product_id = p.id AND sr.status = 'active'
    ), 0) AS currently_reserved
FROM products p
LEFT JOIN stock_balances sb ON p.id = sb.product_id
WHERE p.sku = 'SKU-1003'
GROUP BY p.id, p.sku, p.name;
