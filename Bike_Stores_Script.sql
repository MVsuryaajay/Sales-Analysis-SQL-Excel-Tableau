/*
===============================================================================
Bikestore Sales Performance Analysis
Developer: Musinada Venkata Surya Ajay
Description: 
    This script extracts and aggregates core sales metrics from the BikeStores 
    database. It joins sales and production schemas to provide a consolidated 
    view of revenue, volume, and geographical distribution.
===============================================================================
*/

-- Create Database if not exists
-- CREATE DATABASE BikeStores;
-- USE BikeStores;

SELECT
    ord.order_id AS OrderID,
    CONCAT(cus.first_name, ' ', cus.last_name) AS CustomerName,
    cus.city AS City,
    cus.state AS StateCode,
    ord.order_date AS TransactionDate,
    SUM(ite.quantity) AS UnitsSold,
    SUM(ite.quantity * ite.list_price) AS SalesRevenue,
    pro.product_name AS ProductTitle,
    cat.category_name AS Category,
    sto.store_name AS StoreLocation,
    CONCAT(sta.first_name, ' ', sta.last_name) AS SalesConsultant,
    bra.brand_name AS Brand
FROM sales.orders ord
INNER JOIN sales.customers cus
    ON ord.customer_id = cus.customer_id
INNER JOIN sales.order_items ite
    ON ord.order_id = ite.order_id
INNER JOIN production.products pro
    ON ite.product_id = pro.product_id
INNER JOIN production.categories cat
    ON pro.category_id = cat.category_id
INNER JOIN sales.stores sto
    ON ord.store_id = sto.store_id
INNER JOIN sales.staffs sta
    ON ord.staff_id = sta.staff_id
INNER JOIN production.brands bra
    ON pro.brand_id = bra.brand_id
GROUP BY
    ord.order_id,
    CONCAT(cus.first_name, ' ', cus.last_name),
    cus.city,
    cus.state,
    ord.order_date,
    pro.product_name,
    cat.category_name,
    sto.store_name,
    CONCAT(sta.first_name, ' ', sta.last_name),
    bra.brand_name;
