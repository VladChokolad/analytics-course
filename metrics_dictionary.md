1. Количество заказов (Total Orders)
Смысл: сколько заказов вообще было в базе.
Определение: число строк в таблице заказов.
```sql
SELECT COUNT(*) AS total_orders
FROM olist_orders_dataset;
```
2. Уникальные покупатели (Unique Customers)
Смысл: сколько разных людей совершали покупки.
Определение: число различных customer_id в таблице заказов.

```sql
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM olist_orders_dataset;
```
3. Выручка / GMV (Gross Merchandise Value)
Смысл: общая сумма всех проданных товаров.
Определение: сумма price по всем позициям заказов.

```sql
SELECT SUM(price) AS gmv
FROM olist_order_items_dataset;
```
4. Средний чек (AOV — Average Order Value)
Смысл: сколько в среднем стоит один заказ.
Определение: GMV / количество заказов.

```sql
SELECT 
    SUM(price) / COUNT(DISTINCT order_id) AS aov
FROM olist_order_items_dataset;
```
Важно: делим на COUNT(DISTINCT order_id), а не на COUNT(*), потому что в одном заказе может быть несколько позиций.
5. Конверсия в доставку (Delivery Rate)
Смысл: какая доля заказов доехала до клиента.
Определение: доля заказов со статусом delivered от всех заказов.

```sql
SELECT 
    COUNT(CASE WHEN order_status = 'delivered' THEN 1 END) * 100.0 
    / COUNT(*) AS delivery_rate_pct
FROM olist_orders_dataset;
```
* 100.0 — чтобы получить проценты, а не дробь.
6. Доля отмен (Cancellation Rate)
Смысл: как часто заказы отменяются.
Определение: доля заказов со статусом canceled или unavailable.


1234
7. Среднее время доставки (Average Delivery Time)
Смысл: сколько дней в среднем едет заказ.
Определение: среднее количество дней между покупкой и получением.

```sql
SELECT 
    AVG(
        order_delivered_customer_date::date - order_purchase_timestamp::date
    ) AS avg_delivery_days
FROM olist_orders_dataset
WHERE order_delivered_customer_date IS NOT NULL;
::date — приведение к дате (пройдём на занятии 4). IS NOT NULL — исключаем недошедшие заказы.
```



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
  ```


## 9. Количество доставленных заказов (Delivered Orders Count)
- **Смысл:** сколько заказов успешно доехали до клиента.
- **Формула:** COUNT(*) WHERE order_status = 'delivered'
- **Источник:** `olist_orders_dataset`
- **SQL:**
  ```sql
  SELECT COUNT(*) FILTER (WHERE order_status = 'delivered') AS delivered_orders
  FROM olist_orders_dataset;
  ```

## 10. Кοличествο οтмeнённыx зaказoв (Саnсеlеd Orders Сοunt)
```sql
SELECT COUNT(*) FILTER (WHERE order_status IN ('canceled', 'unavailable')) AS canceled_orders
FROM olist_orders_dataset;
```

## 11. Доля долгодоставленных заказов (Long Delivery Share)

```sql
  SELECT 
      COUNT(CASE WHEN (order_delivered_customer_date::date - order_purchase_timestamp::date) > 15 THEN 1 END) * 100.0 
      / COUNT(*) AS long_delivery_share_pct
  FROM olist_orders_dataset
  WHERE order_status = 'delivered';
```


12. Cpeднее вpeмя достaвки пo мecяцам (Μοnthly Аvеragе Dеlivery Time)

```sql
  SELECT 
      EXTRACT(YEAR FROM order_delivered_customer_date) AS order_year,
      EXTRACT(MONTH FROM order_delivered_customer_date) AS order_month,
      ROUND(AVG((order_delivered_customer_date::date - order_purchase_timestamp::date)), 1) AS avg_delivery_days,
      COUNT(order_id) AS orders_count
  FROM olist_orders_dataset
  WHERE order_status = 'delivered'
  GROUP BY order_year, order_month
  ORDER BY order_year, order_month;
```

## 13. Выручка по категориям товаров (Revenue by Category)
- **Смысл:** сколько денег принесла каждая категория товаров.
- **Формула:** SUM(price) GROUP BY product_category_name
- **Источник:** `olist_order_items_dataset` (цена) + `olist_products_dataset` (категория)
- **SQL:**

```sql
  SELECT 
      product_category_name,
      SUM(price) AS revenue
  FROM olist_order_items_dataset
  INNER JOIN olist_products_dataset ON olist_order_items_dataset.product_id = olist_products_dataset.product_id
  GROUP BY product_category_name
  ORDER BY revenue DESC;
```

## Команды Git для коммита

git add .

git commit -m "Lesson 04: типы данных, приведение типов, работа с датами и NULL"

git log --oneline


