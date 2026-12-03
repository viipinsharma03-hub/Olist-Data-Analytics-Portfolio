--PROJECT: Olist E-Commerce Analytics

--FILE: 01_database_setup.sql

--PURPOSE: Create the project database

CREATE DATABASE Olist_Analysis;

SELECT name
FROM sys.databases
WHERE 
	name LIKE 'Olist_Analysis';

USE Olist_Analysis;

SELECT name 
FROM SYS.TABLES ;

SELECT * FROM olist_customers_dataset;
SELECT * FROM olist_geolocation_dataset;
SELECT * FROM olist_order_items_dataset;
SELECT * FROM olist_order_payments_dataset;
SELECT * FROM olist_order_reviews_dataset;
SELECT * FROM olist_orders_dataset;
SELECT * FROM olist_products_dataset;
SELECT * FROM olist_sellers_dataset;
SELECT * FROM product_category_name_translation;