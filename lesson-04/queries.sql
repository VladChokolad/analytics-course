-- =====================================================
-- УРОК 4: Типы данных, строки, NULL и приведение типов
-- =====================================================
-- БЛОК 1. Просмотр типов колонок
SELECT column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'olist_orders_dataset';
-- БЛОК 2. Приведение типов (CAST / ::)
-- Пример: превращение текста в число
-- SELECT price_text::NUMERIC FROM products;
-- БЛОК 3. Строковые функции
SELECT product_category_name,
    UPPER(product_category_name) AS category_upper,
    LENGTH(product_category_name) AS name_length
FROM olist_products_dataset
LIMIT 5;
-- Поиск категорий ровно из 13 символов
SELECT product_category_name
FROM olist_products_dataset
WHERE LENGTH(product_category_name) = 13;
-- БЛОК 4. COALESCE — замена NULL
SELECT order_id,
    COALESCE(
        order_delivered_customer_date::TEXT,
        'Едет к клиенту'
    ) AS delivery_status
FROM olist_orders_dataset
LIMIT 5;
-- БЛОК 5. Извлечение частей из даты (EXTRACT)
SELECT order_purchase_timestamp,
    EXTRACT(
        YEAR
        FROM order_purchase_timestamp
    ) AS purchase_year,
    EXTRACT(
        MONTH
        FROM order_purchase_timestamp
    ) AS purchase_month,
    EXTRACT(
        DOW
        FROM order_purchase_timestamp
    ) AS day_of_week
FROM olist_orders_dataset
LIMIT 5;
-- Заказы по месяцам (агрегация)
SELECT EXTRACT(
        MONTH
        FROM order_purchase_timestamp
    ) AS order_month,
    COUNT(order_id) AS orders_count
FROM olist_orders_dataset
GROUP BY order_month
ORDER BY orders_count DESC;
-- Фильтр по декабрю
SELECT order_id,
    order_purchase_timestamp
FROM olist_orders_dataset
WHERE EXTRACT(
        MONTH
        FROM order_purchase_timestamp
    ) = 12;
-- БЛОК 6. Арифметика дат — "долгострои"
SELECT order_id,
    (
        order_delivered_customer_date - order_purchase_timestamp
    )::INTEGER AS delivery_days
FROM olist_orders_dataset
WHERE (
        order_delivered_customer_date - order_purchase_timestamp
    )::INTEGER > 15
    AND order_status NOT IN ('canceled', 'unavailable')
LIMIT 5;