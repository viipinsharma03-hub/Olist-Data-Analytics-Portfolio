--PROJECT: Olist E-Commerce Analytics

--FILE: 06_delivery_analysis.sql

--PURPOSE: UNDERSTAND HOW WELL THE MARKETPLACE DELIVERS ORDERS.

USE Olist_Analysis;

/*ANALYSIS 1:
			HERE WE'LL ANALYSE HOW MANY DAYS DOES OLIST TAKE TO DELIVER 
			AN ORDER AFTER PURCHASE?*/
SELECT
    AVG(
        CAST(
            DATEDIFF(
                DAY,
                order_purchase_timestamp,
                order_delivered_customer_date
            ) AS DECIMAL(10,2)
        )
    ) AS average_delivery_days
FROM clean_orders;

/* ANALYSIS 2:
            HERE WE'LL ANALYSE WHAT PERCENTAGE OF DELIVERED ORDERS ARRIVED 
            ON OR BEFORE THE ESTIMATED DELIVERY DATE*/
SELECT
    COUNT(*) AS total_delivered_orders,
    SUM(
        CASE
            WHEN order_delivered_customer_date <= order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS on_time_orders,
    CAST(
        100.0 * SUM(
            CASE
                WHEN order_delivered_customer_date <= order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS on_time_delivery_percentage
FROM clean_orders;

/*ANALYSIS 3:
            NOW WE'LL ANALYSE WHAT PERCENTAGE OF ORDERS ARRIVED AFTER THE
            ESTIMATED DELIVERY DATE*/
SELECT
    COUNT(*) AS total_delivered_orders,
    SUM(
        CASE
            WHEN order_delivered_customer_date > order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS late_orders,
    CAST(
        100.0 * SUM(
            CASE
                WHEN order_delivered_customer_date > order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS late_delivery_percentage

FROM clean_orders;

/*ANALYSIS 4:
            WE'LL ANALYSE WHEN ORDERS ARRIVE LATE, HOW MANY DAYS LATE ARE 
            THEY ON AVERAGE*/
SELECT
    AVG(
        CAST(
            DATEDIFF(
                DAY,
                order_estimated_delivery_date,
                order_delivered_customer_date
            ) AS DECIMAL(10,2)
        )
    ) AS average_delay_days
FROM clean_orders
WHERE order_delivered_customer_date > order_estimated_delivery_date;

/*ANALYSIS 5:
            HERE WE'LL ANALYSE HOW DOES ON-TIME DELIVERY PERFORMANCE 
            CHANGE OVER TIME*/
SELECT
    YEAR(order_purchase_timestamp) AS sales_year,
    MONTH(order_purchase_timestamp) AS sales_month,
    COUNT(*) AS total_orders,
    SUM(
        CASE
            WHEN order_delivered_customer_date <= order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS on_time_orders,
    CAST(
        100.0 * SUM(
            CASE
                WHEN order_delivered_customer_date <= order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS on_time_delivery_percentage
FROM clean_orders
GROUP BY
    YEAR(order_purchase_timestamp),
    MONTH(order_purchase_timestamp)
ORDER BY
    sales_year,
    sales_month;

/*ANALYSIS 6:
            NOW WE'LL ANALYSE WHICH BRAZILIAN STATES HAVE THE HIGHEST DELIVERY DELAYS*/
SELECT
    c.customer_state,
    COUNT(*) AS total_orders,
    SUM(
        CASE
            WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) AS late_orders,
    CAST(
        100.0 * SUM(
            CASE
                WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS late_delivery_percentage
FROM clean_orders o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_state
ORDER BY
    late_delivery_percentage DESC;

/*ANALYSIS 7:
            HERE WE'LL ANAYSE WHICH STATES HAVE THE LONGEST AVERAGE DELIVERY TIMES.*/
SELECT
    c.customer_state,
    AVG(
        CAST(
            DATEDIFF(
                DAY,
                o.order_purchase_timestamp,
                o.order_delivered_customer_date
            ) AS DECIMAL(10,2)
        )
    ) AS average_delivery_days
FROM clean_orders o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_state
ORDER BY
    average_delivery_days DESC;