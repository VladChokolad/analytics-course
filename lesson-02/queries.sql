-- Посмотрите первые 5 строк каждой таблицы
SELECT *
FROM olist_orders_dataset
LIMIT 5;
SELECT *
FROM olist_customers_dataset
LIMIT 5;
SELECT *
FROM olist_order_items_dataset
LIMIT 5;
Задание 2
select *
from olist_orders_dataset
where order_status = 'canceled'
    or order_status = 'unavailable';
Задание 3
select *
from olist_customers_dataset
where customer_city like 'Rio%';
Задание 4
select *
from olist_order_items_dataset
where price < 50.0;
select *
from olist_order_items_dataset
where price between 50.0 AND 200.0;
select *
from olist_order_items_dataset
where price > 200.0;
Задание 5
select *
from olist_orders_dataset
where order_purchase_timestamp >= '2018-03-01'
    and order_purchase_timestamp < '2018-03-31';
Задание 6
select *
from olist_orders_dataset
where order_purchase_timestamp > order_delivered_carrier_date;