-- 1. Какие таблицы есть в моей схеме
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';

-- 2. Какие столбцы и типы у таблицы заказов
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'olist_orders_dataset';

-- 3. Сколько строк в каждой загруженной таблице
SELECT COUNT(*) FROM olist_orders_dataset;      -- ожидаем 99 441 [[1]]
SELECT COUNT(*) FROM olist_order_items_dataset; -- ожидаем 112 650 [[1]]

-- 4. Уникальность ключей
SELECT COUNT(*)            AS rows_total,
       COUNT(DISTINCT order_id)         AS distinct_orders,
       COUNT(DISTINCT customer_id)      AS distinct_customer_ids,
       COUNT(DISTINCT customer_unique_id) AS distinct_people
FROM olist_customers_dataset;