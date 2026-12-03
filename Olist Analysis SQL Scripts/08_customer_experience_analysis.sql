--PROJECT: Olist E-Commerce Analytics

--FILE: 08_experience_analysis.sql

--PURPOSE: UNDERSTAND CUSTOMER SATISFACTION AND REVIEW PERFORMANCE.

USE Olist_Analysis;

/* ANALYSIS 1: 
            WE'LL ANALYSE THE TOTAL REVIEWS AND AVERAGE REVIEW SCORE */
SELECT
    COUNT(*) AS total_reviews,
    AVG(CAST(review_score AS DECIMAL(10,2))) AS average_review_score
FROM olist_order_reviews_dataset;

/* ANALYSIS 2: 
            HERE, WE'LL REVIEW SCORE DISTRIBUTION*/
SELECT
    review_score,
    COUNT(*) AS total_reviews,
    CAST(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS review_percentage
FROM olist_order_reviews_dataset
GROUP BY review_score
ORDER BY review_score;

/* ANALYSIS 3: 
            HERE WE'LL ANALYSE THE AVERAGE REVIEW SCORE BY PRODUCT CATEGORY */
SELECT
    COALESCE(
        t.column2,
        p.product_category_name,
        'Unknown'
    ) AS product_category,
    COUNT(*) AS total_reviews,
    AVG(CAST(r.review_score AS DECIMAL(10,2))) AS average_review_score
FROM olist_order_reviews_dataset r
INNER JOIN olist_orders_dataset o
    ON r.order_id = o.order_id
INNER JOIN olist_order_items_dataset oi
    ON o.order_id = oi.order_id
INNER JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.column1
WHERE o.order_status = 'delivered'
GROUP BY
    COALESCE(
        t.column2,
        p.product_category_name,
        'Unknown'
    )
ORDER BY average_review_score DESC;

/*ANALYSIS 4: 
            HERE, WE'LL ANALYSE SCORE BY DELIVERY PERFORMANCE */
SELECT
    CASE
        WHEN o.order_delivered_customer_date <=
             o.order_estimated_delivery_date
        THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,
    COUNT(*) AS total_reviews,
    AVG(CAST(r.review_score AS DECIMAL(10,2)))
        AS average_review_score
FROM olist_order_reviews_dataset r
INNER JOIN olist_orders_dataset o
    ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY
    CASE
        WHEN o.order_delivered_customer_date <=
             o.order_estimated_delivery_date
        THEN 'On Time'
        ELSE 'Late'
    END;

/*ANALYSIS 5:
            NOW, WE'LL ANALYSE MONTHLY AVERAGE REVIEW SCORE */
SELECT
    YEAR(o.order_purchase_timestamp) AS review_year,
    MONTH(o.order_purchase_timestamp) AS review_month,
    COUNT(*) AS total_reviews,
    AVG(CAST(r.review_score AS DECIMAL(10,2)))
        AS average_review_score
FROM olist_order_reviews_dataset r
INNER JOIN olist_orders_dataset o
    ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY review_year, review_month;

/*ANALYSIS 6:
            NOW, WE'LL ANAYSE REVIEWS WITH WRITTEN COMMENTS*/
SELECT
    COUNT(*) AS total_reviews,
    SUM(
        CASE
            WHEN review_comment_message IS NOT NULL
             AND LTRIM(RTRIM(review_comment_message)) <> ''
            THEN 1
            ELSE 0
        END
    ) AS reviews_with_comments,
    SUM(
        CASE
            WHEN review_comment_message IS NULL
              OR LTRIM(RTRIM(review_comment_message)) = ''
            THEN 1
            ELSE 0
        END
    ) AS reviews_without_comments
FROM olist_order_reviews_dataset;
