--PROJECT: Olist E-Commerce Analytics

--FILE: 02_data_quality_cheaks.sql

--PURPOSE: Check whether our imported data is accurate and reliable before analysis.

USE Olist_Analysis;

--1. WE'LL SEE HOW MANY RECORDS ARE IN EACH RECORD.
SELECT 
    'Orders' AS table_name,
    COUNT(*) AS total_records
FROM olist_orders_dataset

UNION ALL

SELECT 
    'Order Items',
    COUNT(*)
FROM olist_order_items_dataset

UNION ALL

SELECT 
    'Payments',
    COUNT(*)
FROM olist_order_payments_dataset

UNION ALL

SELECT 
    'Reviews',
    COUNT(*)
FROM olist_order_reviews_dataset

UNION ALL

SELECT 
    'Customers',
    COUNT(*)
FROM olist_customers_dataset

UNION ALL

SELECT 
    'Products',
    COUNT(*)
FROM olist_products_dataset

UNION ALL

SELECT 
    'Sellers',
    COUNT(*)
FROM olist_sellers_dataset

UNION ALL

SELECT 
    'Geolocation',
    COUNT(*)
FROM olist_geolocation_dataset

UNION ALL

SELECT 
    'Category Translation',
    COUNT(*)
FROM product_category_name_translation;

-- 2. NOW WE'LL CHEAK IF THERE IS ANY DUPLICATE RECORDS.
SELECT
    order_id,
    COUNT(*) AS occurrences
FROM olist_orders_dataset
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT
    customer_id,
    COUNT(*) AS occurrences
FROM olist_customers_dataset
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT
    product_id,
    COUNT(*) AS occurrences
FROM olist_products_dataset
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT
    order_id,
    order_item_id,
    COUNT(*) AS occurrences
FROM olist_order_items_dataset
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

-- 3. NOW WE'LL SEE IF THERE ARE NULL VALUES IN ANY IMPORTANT COLUMNS OR NOT.
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE 
        WHEN customer_id IS NULL
        THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE 
        WHEN order_purchase_timestamp IS NULL
        THEN 1 ELSE 0 END) AS missing_purchase_date,
    SUM(CASE 
        WHEN order_status IS NULL
        THEN 1 ELSE 0 END) AS missing_order_status,
    SUM(CASE 
        WHEN order_delivered_customer_date IS NULL
        THEN 1 ELSE 0 END) AS missing_delivery_date
FROM olist_orders_dataset;

SELECT
    COUNT(*) AS total_items,
    SUM(CASE 
        WHEN product_id IS NULL
        THEN 1 ELSE 0 END) AS missing_product_id,

    SUM(CASE 
        WHEN seller_id IS NULL
        THEN 1 ELSE 0 END) AS missing_seller_id,

    SUM(CASE 
        WHEN price IS NULL
        THEN 1 ELSE 0 END) AS missing_price,

    SUM(CASE 
        WHEN freight_value IS NULL
        THEN 1 ELSE 0 END) AS missing_freight
FROM olist_order_items_dataset;

SELECT
    COUNT(*) AS total_customers,
    SUM(CASE 
        WHEN customer_unique_id IS NULL
        THEN 1 ELSE 0 END) AS missing_unique_id,

    SUM(CASE 
        WHEN customer_city IS NULL
        THEN 1 ELSE 0 END) AS missing_city,

    SUM(CASE 
        WHEN customer_state IS NULL
        THEN 1 ELSE 0 END) AS missing_state
FROM olist_customers_dataset;

-- 4. NOW WE'LL CHEAK WEATHER THE ORDER TIMESTAMPS ARE LOGICAL.
SELECT
    order_id,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM olist_orders_dataset
WHERE
    (order_approved_at IS NOT NULL
     AND order_approved_at < order_purchase_timestamp)
 OR 
    (order_delivered_carrier_date IS NOT NULL
     AND order_delivered_carrier_date < order_purchase_timestamp)
 OR 
    (order_delivered_customer_date IS NOT NULL
     AND order_delivered_customer_date < order_purchase_timestamp)
 OR 
    (order_delivered_customer_date IS NOT NULL
     AND order_delivered_carrier_date IS NOT NULL
     AND order_delivered_customer_date < order_delivered_carrier_date);

SELECT
    order_status,
    COUNT(*) AS orders_without_delivery_date
FROM olist_orders_dataset
WHERE order_delivered_customer_date IS NULL
GROUP BY order_status
ORDER BY orders_without_delivery_date DESC;

-- 5. NOW WE'LL SEE THE ORDER STATUSES
SELECT
    order_status,
    COUNT(*) AS total_orders,
    CAST(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER ()
        AS DECIMAL(5,2)
    ) AS percentage
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;

-- 6. NOW WE'LL CHEAK THE ITEM PRICES, FRIGHT VALUES AND ARE THERE ZERO, NEGATIVE OR UNUSUAL PRICES.
SELECT *
FROM olist_order_items_dataset
WHERE price <= 0
   OR freight_value < 0;

SELECT
    MAX(price) AS highest_price,
    MIN(price) AS lowest_price,
    AVG(price) AS average_price,
    MAX(freight_value) AS highest_freight,
    AVG(freight_value) AS average_freight
FROM olist_order_items_dataset;

SELECT TOP 20
    order_id,
    product_id,
    price,
    freight_value
FROM dbo.olist_order_items_dataset
ORDER BY price DESC;

--7. ARE THERE ANY RECORDS WITHOUT MATCHING PARENT RECCORD
SELECT
    COUNT(*) AS unmatched_order_items
FROM olist_order_items_dataset oi
LEFT JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

SELECT
    COUNT(*) AS unmatched_orders
FROM olist_orders_dataset o
LEFT JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT
    COUNT(*) AS unmatched_products
FROM olist_order_items_dataset oi
LEFT JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

SELECT
    COUNT(*) AS unmatched_sellers
FROM olist_order_items_dataset oi
LEFT JOIN olist_sellers_dataset s
    ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL;
