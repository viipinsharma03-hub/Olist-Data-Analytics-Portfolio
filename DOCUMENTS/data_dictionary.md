# Data Dictionary

## Project overview

|Attribute|Details|
|-|-|
|Project|Olist Brazilian E-Commerce Data Analysis|
|Database platform|Microsoft SQL Server|
|SQL interface|SQL Server Management Studio (SSMS)|
|Database name used in the SQL project scripts|`Olist\_Analysis`|
|Source|Olist Brazilian E-Commerce Public Dataset (Kaggle)|
|Source format|CSV|
|Reporting currency|Brazilian real (BRL / R$)|
|Analysis tools|T-SQL and Power BI|

This dictionary describes the nine source tables, their row-level grain, important fields and analytical purpose. It is intentionally a table-level and key-field dictionary: the retained project evidence does not establish every physical SQL data type, nullability setting, or database constraint. Those details are not guessed here.

## 

## Source tables

|Table|Grain (one row represents)|Purpose|Important fields|
|-|-|-|-|
|`olist\_orders\_dataset`|One order|Order lifecycle, status and timestamps|`order\_id`, `customer\_id`, `order\_status`, purchase/approval/carrier/delivery/estimated-delivery timestamps|
|`olist\_order\_items\_dataset`|One item line within an order|Item sales, freight, product and seller analysis|`order\_id`, `order\_item\_id`, `product\_id`, `seller\_id`, `shipping\_limit\_date`, `price`, `freight\_value`|
|`olist\_order\_payments\_dataset`|One payment record|Payment methods, installments and payment amounts|`order\_id`, `payment\_sequential`, `payment\_type`, `payment\_installments`, `payment\_value`|
|`olist\_order\_reviews\_dataset`|One review record|Review scores and written feedback|`review\_id`, `order\_id`, `review\_score`, comment fields, review timestamps|
|`olist\_customers\_dataset`|One customer/order customer record|Customer identity and geography|`customer\_id`, `customer\_unique\_id`, customer ZIP prefix, city and state|
|`olist\_products\_dataset`|One product|Product attributes and category analysis|`product\_id`, `product\_category\_name`, product dimensions and weight|
|`olist\_sellers\_dataset`|One seller|Seller attributes and geography|`seller\_id`, seller ZIP prefix, city and state|
|`olist\_geolocation\_dataset`|One ZIP-code geolocation record|Geographic enrichment and mapping|ZIP prefix, latitude, longitude, city and state|
|`product\_category\_name\_translation`|One category translation|Maps source category codes to English labels|`product\_category\_name`, `product\_category\_name\_english`|

## 

## Key identifiers and relationships

|Field|Meaning|Analytical use|
|-|-|-|
|`order\_id`|Order identifier|Connects orders with item lines, payments and reviews|
|`customer\_id`|Customer record identifier|Connects an order to a customer record|
|`customer\_unique\_id`|Customer-level unique identifier|Used for unique-customer and repeat-customer calculations|
|`order\_item\_id`|Item sequence within an order|Distinguishes item lines belonging to the same order|
|`product\_id`|Product identifier|Connects item lines to product attributes|
|`seller\_id`|Seller identifier|Connects item lines to seller attributes|
|`product\_category\_name`|Source category code|Join key to the category translation table|
|`product\_category\_name\_english`|English category label|Selected from `product\_category\_name\_translation` after joining|

### 

### Relationship map

* `olist\_orders\_dataset.order\_id` is the order-level identifier.
* `olist\_order\_items\_dataset.order\_id` relates item lines to orders.
* `olist\_order\_payments\_dataset.order\_id` relates payment records to orders. One order can have multiple payment records.
* `olist\_order\_reviews\_dataset.order\_id` relates reviews to orders.
* `olist\_orders\_dataset.customer\_id` relates orders to `olist\_customers\_dataset.customer\_id`.
* `olist\_order\_items\_dataset.product\_id` relates item lines to `olist\_products\_dataset.product\_id`.
* `olist\_order\_items\_dataset.seller\_id` relates item lines to `olist\_sellers\_dataset.seller\_id`.
* `olist\_products\_dataset.product\_category\_name` relates to `product\_category\_name\_translation.product\_category\_name`.
* `olist\_geolocation\_dataset` provides ZIP-code-level geographic attributes. ZIP prefixes can have multiple geolocation records, so it should not automatically be treated as a unique one-row-per-ZIP dimension.

These are analytical relationships. Do not assume that every relationship is implemented as a physical foreign-key constraint in SQL Server.

## 

## Measures and business fields

|Field / concept|Meaning|Usage guidance|
|-|-|-|
|`price`|Item price on an order-item row|Used for item-price revenue|
|`freight\_value`|Freight charged on an item line|Keep separate from item-price revenue unless a KPI explicitly includes it|
|`payment\_value`|Amount on a payment record|Payment totals are not interchangeable with item-price revenue|
|`order\_status`|Order lifecycle status|Used to define order populations|
|Purchase timestamp|Time an order was placed|Used for order and sales trends|
|Actual delivery timestamp|Time the order was delivered|Used for delivery duration|
|Estimated delivery timestamp|Promised/estimated delivery time|Compared with actual delivery for on-time/late classification|
|`review\_score`|Customer rating from 1 to 5|Used for review averages and distributions|
|Review comment|Optional written feedback|Used to classify reviews with or without comments|
|Customer state|State associated with the customer|Customer and sales geography|
|Seller state|State associated with the seller|Seller geography|

## 

## Grain and modelling cautions

1. The order-items table is at item-line grain. Its row count is not the same as the number of distinct orders.
2. The payments table can contain multiple rows per order. Use distinct order counts when the KPI is an order count.
3. `customer\_id` and `customer\_unique\_id` represent different concepts. Use `customer\_unique\_id` for person-level customer metrics in this project.
4. Geolocation can contain multiple rows for a ZIP prefix. Aggregate or deliberately deduplicate before joining it to a one-row-per-ZIP dimension.
5. The English category label belongs to the translation table, not inherently to the products source table. Join the mapping using `product\_category\_name`.
6. Reviews and delivered orders are different populations and have different grains.

## 

## Schema detail limitation

The available project evidence does not confirm the complete physical column inventory, SQL Server data types, nullability, primary-key declarations or foreign-key declarations for all nine imported tables. This document therefore avoids inventing those details. The field names above are the key fields documented in the project materials, not a claim that they are every column in each table.

