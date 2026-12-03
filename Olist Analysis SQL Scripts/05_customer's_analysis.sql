--PROJECT: Olist E-Commerce Analytics

--FILE: 05_customer_analysis.sql

--PURPOSE: UNDERSTAND WHO IS BUYING AND WHERE CUSTOMERS ARE LOCATED.

USE Olist_Analysis;

/* ANALYSIS 1:
			HERE, WE'LL ANALYSE HOW MANY UNIQUE CUSTOMERS PLACED DELIVERED ORDERS*/
SELECT
    COUNT(DISTINCT c.customer_unique_id) AS total_unique_customers
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered';

/* ANALYSIS 2:
            NOW, WE'LL ANALYSE HOW MANY CUSTOMERS PLACED MORE THAN ONE 
            DELIVERED ORDER*/
WITH CustomerOrders AS
(
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM olist_orders_dataset o
    INNER JOIN olist_customers_dataset c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*) AS repeat_customers
FROM CustomerOrders
WHERE total_orders > 1;

/*ANALYSIS 3:
            WE'LL ANALYSE HOW MANY CUSTOMERS PURCHASED ONLY ONCE */
WITH CustomerOrders AS
(
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM olist_orders_dataset o
    INNER JOIN olist_customers_dataset c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*) AS one_time_customers
FROM CustomerOrders
WHERE total_orders = 1;

/*ANALYSIS 4:
            NOW, WE'LL ANALYSE HOW MANY ORDERS DOES EACH CUSTOMER PLACED*/
SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY
    c.customer_unique_id
ORDER BY
    total_orders DESC;

/*ANALYSIS 5:
            ANALYSIS FOR WHICH CUSTOMER GENERATES THE HIGHEST REVENUE*/
SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.price) AS total_revenue
FROM dbo.olist_orders_dataset o
INNER JOIN dbo.olist_customers_dataset c
    ON o.customer_id = c.customer_id
INNER JOIN dbo.olist_order_items_dataset oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    c.customer_unique_id
ORDER BY
    total_revenue DESC;

/*ANALYSIS 6:
            NOW WE'LL ANALYSE WHCIH BRAZILLIAN STATE HAVE THE HIGHEST 
            NUMBER OF CUSTOMERS*/
SELECT
    c.customer_state,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY
    c.customer_state
ORDER BY
    total_customers DESC;

/* ANALYSIS 7:
            NOW WE'LL ANALYSE ABOUT WHAT ARE THE REPEAT PERCENTAGE OF CUSTOMERS*/
WITH CustomerOrders AS
(
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM olist_orders_dataset o
    INNER JOIN olist_customers_dataset c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    CAST(
        100.0 * SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS repeat_customer_percentage
FROM CustomerOrders;