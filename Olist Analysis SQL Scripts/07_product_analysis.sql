--PROJECT: Olist E-Commerce Analytics

--FILE: 07_product_analysis.sql

--PURPOSE: FIND OUT WHICH PRODUCTS AND CATEGORIES PERFORM BEST.

USE Olist_Analysis;

/*ANALYSIS 1:
            WE'LL ANALYSE TOTAL PRODUCTS SOLD AND PRODUCT REVENUE*/
SELECT
    COUNT(*) AS total_items_sold,
    SUM(price) AS total_product_revenue
FROM olist_order_items_dataset oi
INNER JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

/*ANALYSIS 2:
            HERE WE'LL ANALYSE THE REVENUE BY PRODUCT CATEGORY*/
SELECT
    COALESCE(t.column2,
             p.product_category_name,
             'Unknown') AS product_category,
    COUNT(*) AS items_sold,
    SUM(oi.price) AS total_revenue
FROM olist_order_items_dataset oi
INNER JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
INNER JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.column1
WHERE o.order_status = 'delivered'
GROUP BY
    COALESCE(t.column2,
             p.product_category_name,
             'Unknown')
ORDER BY total_revenue DESC;

/*ANALYSIS 3: 
            HERE WE'LL ANALYSE THE TOP 10 PRODUCTS BY REVENUE */
SELECT TOP 10
    oi.product_id,
    COUNT(*) AS items_sold,
    SUM(oi.price) AS total_revenue
FROM olist_order_items_dataset oi
INNER JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.product_id
ORDER BY total_revenue DESC;

/* ANALYSIS 4: 
            HERE WE'LL ANALYSE THE TOP 10 PRODUCTS BY QUANTITY SOLD*/
SELECT TOP 10
    oi.product_id,
    COUNT(*) AS items_sold,
    SUM(oi.price) AS total_revenue
FROM olist_order_items_dataset oi
INNER JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.product_id
ORDER BY items_sold DESC;

/*ANALYSIS 5: 
            NOW, WE'LL ANALYSE THE SELLER PERFORMANCE*/
SELECT
    oi.seller_id,
    COUNT(*) AS items_sold,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.price) AS total_revenue,
    AVG(oi.price) AS average_item_price
FROM olist_order_items_dataset oi
INNER JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.seller_id
ORDER BY total_revenue DESC;

/* ANALYSIS 6: 
            NOW, WE'LL ANALYSE THE MONTHLY PRODUCT CATEGORY REVENUE*/
SELECT
    YEAR(o.order_purchase_timestamp) AS sales_year,
    MONTH(o.order_purchase_timestamp) AS sales_month,
    COALESCE(t.column2,
             p.product_category_name,
             'Unknown') AS product_category,
    SUM(oi.price) AS monthly_revenue
FROM olist_order_items_dataset oi
INNER JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
INNER JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.column1
WHERE o.order_status = 'delivered'
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp),
    COALESCE(t.column2,
             p.product_category_name,
             'Unknown')
ORDER BY sales_year, sales_month, monthly_revenue DESC;