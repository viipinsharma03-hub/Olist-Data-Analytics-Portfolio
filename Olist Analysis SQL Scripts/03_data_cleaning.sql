--PROJECT: Olist E-Commerce Analytics

--FILE: 03_data_cleaning.sql

--PURPOSE: PREPARE RELIABLE DATA FOR ANALYSIS WITHOUT DAMAGING THE ORIGINAL IMPORTED TABLES.

USE Olist_Analysis;

-- 1. WE'LL CREATE VIEWS FOR ORDERS,PRODUCTS,CUSTOMERS,ORDER ITEMS.
CREATE OR ALTER VIEW clean_orders
AS
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_purchase_timestamp IS NOT NULL
  AND order_delivered_carrier_date IS NOT NULL
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
  AND order_delivered_carrier_date >= order_purchase_timestamp
  AND order_delivered_customer_date >= order_delivered_carrier_date;

CREATE OR ALTER VIEW clean_products
AS
SELECT
    p.product_id,
    p.product_category_name,
    COALESCE(
        NULLIF(LTRIM(RTRIM(t.column2)), ''),
        NULLIF(LTRIM(RTRIM(p.product_category_name)), ''),
        'Unknown'
    ) AS product_category,
    p.product_name_lenght,
    p.product_description_lenght,
    p.product_photos_qty,
    p.product_weight_g,
    p.product_length_cm,
    p.product_height_cm,
    p.product_width_cm
FROM dbo.olist_products_dataset p
LEFT JOIN dbo.product_category_name_translation t
    ON p.product_category_name = t.column1;

CREATE OR ALTER VIEW clean_customers
AS
SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
FROM olist_customers_dataset
WHERE customer_id IS NOT NULL
  AND customer_unique_id IS NOT NULL;

CREATE OR ALTER VIEW clean_order_items
AS
SELECT
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    price,
    freight_value
FROM olist_order_items_dataset
WHERE order_id IS NOT NULL
  AND product_id IS NOT NULL
  AND seller_id IS NOT NULL
  AND price >= 0
  AND freight_value >= 0;

-- 2. NOW WE'LL CHEAK WEATHER OUR VIEWS WORKING OR NOT AND ROWS COUNT FOR EACH VIEWS.
SELECT TOP 10 * FROM clean_orders;

SELECT TOP 10 * FROM clean_products;

SELECT TOP 10 * FROM clean_customers;

SELECT TOP 10 * FROM clean_order_items;

SELECT 
    'Clean Orders' AS view_name, 
    COUNT(*) AS total_rows
FROM clean_orders

UNION ALL

SELECT 
    'Clean Products', 
    COUNT(*)
FROM clean_products

UNION ALL

SELECT 
    'Clean Customers', 
    COUNT(*)
FROM clean_customers

UNION ALL

SELECT 
    'Clean Order Items', 
    COUNT(*)
FROM clean_order_items;