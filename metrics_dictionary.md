1. Количество заказов (Total Orders)
Смысл: сколько заказов вообще было в базе.
Определение: число строк в таблице заказов.

SELECT COUNT(*) AS total_orders
FROM olist_orders_dataset;
2. Уникальные покупатели (Unique Customers)
Смысл: сколько разных людей совершали покупки.
Определение: число различных customer_id в таблице заказов.

SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM olist_orders_dataset;
3. Выручка / GMV (Gross Merchandise Value)
Смысл: общая сумма всех проданных товаров.
Определение: сумма price по всем позициям заказов.

SELECT SUM(price) AS gmv
FROM olist_order_items_dataset;
4. Средний чек (AOV — Average Order Value)
Смысл: сколько в среднем стоит один заказ.
Определение: GMV / количество заказов.

SELECT 
    SUM(price) / COUNT(DISTINCT order_id) AS aov
FROM olist_order_items_dataset;
⚠️ Важно: делим на COUNT(DISTINCT order_id), а не на COUNT(*), потому что в одном заказе может быть несколько позиций.
5. Конверсия в доставку (Delivery Rate)
Смысл: какая доля заказов доехала до клиента.
Определение: доля заказов со статусом delivered от всех заказов.

SELECT 
    COUNT(CASE WHEN order_status = 'delivered' THEN 1 END) * 100.0 
    / COUNT(*) AS delivery_rate_pct
FROM olist_orders_dataset;
* 100.0 — чтобы получить проценты, а не дробь.
6. Доля отмен (Cancellation Rate)
Смысл: как часто заказы отменяются.
Определение: доля заказов со статусом canceled или unavailable.


1234
7. Среднее время доставки (Average Delivery Time)
Смысл: сколько дней в среднем едет заказ.
Определение: среднее количество дней между покупкой и получением.

SELECT 
    AVG(
        order_delivered_customer_date::date - order_purchase_timestamp::date
    ) AS avg_delivery_days
FROM olist_orders_dataset
WHERE order_delivered_customer_date IS NOT NULL;
⚠️ ::date — приведение к дате (пройдём на занятии 4). IS NOT NULL — исключаем недошедшие заказы.



Порядок выполнения SQL (важно!)
Чтобы никогда не путаться, запомни, в каком порядке база данных на самом деле читает твой запрос:
FROM (откуда берем)
WHERE (отсеиваем лишние строки)
GROUP BY (собираем в кучки)
HAVING (отсеиваем лишние кучки)
SELECT (выбираем, что показать)
ORDER BY (сортируем)
LIMIT (обрезаем)


## 8. Среднее время доставки (Average Delivery Time)
- **Смысл:** сколько дней в среднем едет заказ от покупки до получения клиентом.
- **Формула:** AVG(order_delivered_customer_date - order_purchase_timestamp)
- **Источник:** `olist_orders_dataset`
- **SQL:**
  ```sql
  SELECT 
      AVG(
          (order_delivered_customer_date - order_purchase_timestamp)::INTEGER
      ) AS avg_delivery_days
  FROM olist_orders_dataset
  WHERE order_delivered_customer_date IS NOT NULL;