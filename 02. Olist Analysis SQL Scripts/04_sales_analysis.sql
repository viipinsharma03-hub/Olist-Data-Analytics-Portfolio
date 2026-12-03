--PROJECT: Olist E-Commerce Analytics

--FILE: 04_sales_analysis.sql

--PURPOSE: UNDERSTAND THE MARKETPLACE'S SALES PERFORMANCE.

USE Olist_Analysis;

/* ANALYSIS 1: 
            WE'LL ANALYSE THE TOTAL REVENUE GENERATED FROM DELIVERED ORDERS */
SELECT
    SUM(oi.price) AS total_revenue
FROM olist_order_items_dataset oi
INNER JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

/*ANALYSIS 2:
            NOW WE'LL ANALYSE HOW MANY ORDERS WERE SUCCESSFULLY DELIVERED*/
SELECT
    COUNT(DISTINCT order_id) AS total_delivered_orders
FROM olist_orders_dataset
WHERE order_status = 'delivered';

/* ANALYSIS 3:
            NOW WE'LL ANALYSE HOW DOES REVENUE CHANGE MONTH BY MONTH? */
SELECT
    YEAR(o.order_purchase_timestamp) AS sales_year,
    MONTH(o.order_purchase_timestamp) AS sales_month,
    SUM(oi.price) AS monthly_revenue
FROM olist_orders_dataset o
INNER JOIN olist_order_items_dataset oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY
    sales_year,
    sales_month;

/* ANALYSIS 4:
            HERE WE'LL ANALYSE How HOW MUCH DOES A CUSTOMER SPEND ON 
            AVARAGE PER DELIVERED ORDER */
WITH OrderRevenue AS
(
    SELECT
        o.order_id,
        SUM(oi.price) AS order_revenue
    FROM olist_orders_dataset o
    INNER JOIN olist_order_items_dataset oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY o.order_id
)
SELECT
    AVG(order_revenue) AS average_order_value
FROM OrderRevenue;

/* ANALYSIS 5: 
            NOW WE'LL ANALYSE ABOUT WHICH BRAZILLIAN STATES GENERATE
            THE HIGHEST REVENUE*/
SELECT
    c.customer_state,
    SUM(oi.price) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM olist_orders_dataset o
INNER JOIN olist_order_items_dataset oi
    ON o.order_id = oi.order_id
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY
    c.customer_state
ORDER BY
    total_revenue DESC;

/* ANALYSIS 6:
            NOW WE'LL ANALYSE ABOUT WHICH PAYMENT METHODS ARE MOST 
            COMMONLY USED*/
SELECT
    p.payment_type,
    COUNT(*) AS payment_records,
    SUM(p.payment_value) AS total_payment_value
FROM olist_order_payments_dataset p
INNER JOIN olist_orders_dataset o
    ON p.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    p.payment_type
ORDER BY
    total_payment_value DESC;

/* ANALYSIS 7:
            NOW WE'LL ANALYSE THE REVENUE BY PAYMENT TYPE */
SELECT
    p.payment_type,
    COUNT(DISTINCT p.order_id) AS total_orders,
    SUM(p.payment_value) AS total_payment_value,
    AVG(p.payment_value) AS average_payment_record_value
FROM olist_order_payments_dataset p
INNER JOIN olist_orders_dataset o
    ON p.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    p.payment_type
ORDER BY
    total_payment_value DESC;

--CHEAKS...

/*COMPARING DELIVERED ORDER*/
SELECT
    COUNT(DISTINCT order_id) AS delivered_orders
FROM olist_orders_dataset
WHERE order_status = 'delivered';

/*CHEAKING FOR MISSING OR NEGATIVE ITEM PRICES*/
SELECT
    COUNT(*) AS total_items,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS missing_prices,
    SUM(CASE WHEN price < 0 THEN 1 ELSE 0 END) AS negative_prices
FROM olist_order_items_dataset;

/*CHEAKING FOR MONTHLY REVENUE OUTPUT*/
SELECT
    MIN(order_purchase_timestamp) AS first_purchase,
    MAX(order_purchase_timestamp) AS last_purchase
FROM olist_orders_dataset
WHERE order_status = 'delivered';