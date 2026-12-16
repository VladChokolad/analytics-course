-- =====================================================
-- УРОК 6: JOIN — соединение таблиц
-- =====================================================
-- ЗАДАЧА 1. Топ-5 штатов по количеству заказов
-- Соединяем заказы и клиентов, группируем по штату
SELECT c.customer_state,
    COUNT(o.order_id) AS orders_count
FROM olist_orders_dataset o
    JOIN olist_customers_dataset c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY orders_count DESC
LIMIT 5;
-- ЗАДАЧА 2. Товары, которые никогда не продавались
-- Используем LEFT JOIN и ищем NULL в правой таблице
SELECT p.product_id
FROM olist_products_dataset p
    LEFT JOIN olist_order_items_dataset oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;
-- ЗАДАЧА 3. Топ-3 города по успешно доставленным заказам
-- Фильтруем по статусу, используем алиасы для всех колонок
SELECT c.customer_city,
    COUNT(o.order_id) AS orders_count
FROM olist_orders_dataset o
    JOIN olist_customers_dataset c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_city
ORDER BY orders_count DESC
LIMIT 3;