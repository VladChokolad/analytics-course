-- =====================================================
-- УРОК 5: Повторение — бизнес-кейс "Анализ проблемных заказов"
-- =====================================================
-- ЗАДАЧА 1. Общая картина по доставкам
-- Считаем общее количество заказов, доставленных и отменённых
SELECT COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE order_status = 'delivered'
    ) AS delivered_orders,
    COUNT(*) FILTER (
        WHERE order_status IN ('canceled', 'unavailable')
    ) AS canceled_orders
FROM olist_orders_dataset;
-- Альтернативный вариант через CASE WHEN (если FILTER не поддерживается)
SELECT COUNT(*) AS total_orders,
    COUNT(
        CASE
            WHEN order_status = 'delivered' THEN 1
        END
    ) AS delivered_orders,
    COUNT(
        CASE
            WHEN order_status IN ('canceled', 'unavailable') THEN 1
        END
    ) AS canceled_orders
FROM olist_orders_dataset;
-- ЗАДАЧА 2. Поиск "долгостроев" — заказы, которые ехали больше 15 дней
-- Только успешно доставленные заказы, отсортированные по времени доставки
SELECT order_id,
    order_purchase_timestamp,
    order_delivered_customer_date,
    (
        order_delivered_customer_date::date - order_purchase_timestamp::date
    ) AS delivery_days
FROM olist_orders_dataset
WHERE order_status = 'delivered'
    AND (
        order_delivered_customer_date::date - order_purchase_timestamp::date
    ) > 15
ORDER BY delivery_days DESC
LIMIT 10;
-- ЗАДАЧА 3. Сезонность доставки — среднее время доставки по месяцам
-- Только доставленные заказы, сгруппированные по году и месяцу
SELECT EXTRACT(
        YEAR
        FROM order_delivered_customer_date
    ) AS order_year,
    EXTRACT(
        MONTH
        FROM order_delivered_customer_date
    ) AS order_month,
    ROUND(
        AVG(
            (
                order_delivered_customer_date::date - order_purchase_timestamp::date
            )
        ),
        1
    ) AS avg_delivery_days,
    COUNT(order_id) AS orders_count
FROM olist_orders_dataset
WHERE order_status = 'delivered'
GROUP BY order_year,
    order_month
ORDER BY order_year,
    order_month;