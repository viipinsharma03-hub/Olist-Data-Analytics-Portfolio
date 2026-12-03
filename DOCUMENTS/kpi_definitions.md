# KPI Definitions

## Purpose and conventions

This document defines the business metrics reported by the Olist SQL Server analysis. KPI populations must be labelled clearly because different SQL analyses may use different filters or join requirements.

|Convention|Definition|
|-|-|
|Currency|Brazilian real (BRL / R$)|
|Item revenue|Sum of item `price`; freight is separate unless explicitly stated|
|Order count|Count distinct `order\_id` when counting orders from a multi-row table|
|Customer count|Count distinct `customer\_unique\_id` for person-level customer metrics|
|Delivery population|Delivered orders with the timestamp fields required by the delivery calculation|
|Review population|Review records included by the customer-experience analysis|
|Monetary precision|Use fixed-precision `DECIMAL` for financial reporting and round for display|

## 

## 1\. Sales and order KPIs

|KPI|Definition|Reported result|Notes|
|-|-|-:|-|
|Total Revenue|Sum of item `price` for the sales-analysis population|R$13,221,498.11|Item-price revenue; freight is treated separately|
|Delivered Orders — Sales Analysis|Distinct orders classified as delivered in the sales-analysis population|96,478|Differs from delivery-analysis population|
|Average Order Value (AOV)|Sales-analysis revenue divided by delivered orders in the same sales-analysis population|R$137.04|Reported underlying value approximately R$137.041586|
|Items Sold / Item Lines — Sales Analysis|Count of item rows in the sales-analysis population|112,650|Item lines, not distinct orders|
|Payment Value by Type|Sum of `payment\_value` grouped by payment type|Credit card: R$12,101,094.88; boleto: R$2,769,932.58; voucher: R$343,013.19; debit card: R$208,421.12|Payment records can be multiple per order|

### Supporting formulas

* **Total Revenue** = `SUM(price)` over the defined sales-analysis item population.
* **AOV** = Total Revenue / Delivered Orders, using the same analysis population.
* **Payment Value by Type** = `SUM(payment\_value)` grouped by `payment\_type`.

Do not substitute payment totals for item-price revenue. Payment records and order-item records have different grains and may represent different components.

## 

## 2\. Customer KPIs

|KPI|Definition|Reported result|
|-|-|-:|
|Unique Customers|Distinct `customer\_unique\_id` in the customer-analysis population|93,358|
|Repeat Customers|Distinct customers with more than one distinct order|2,801|
|One-Time Customers|Unique customers minus repeat customers|90,557|
|Repeat Customer Rate|Repeat customers / unique customers × 100|3.00%|

### Supporting formulas

* **Unique Customers** = `COUNT(DISTINCT customer\_unique\_id)`.
* **Repeat Customers** = count of distinct `customer\_unique\_id` values with more than one distinct `order\_id`.
* **One-Time Customers** = Unique Customers − Repeat Customers.
* **Repeat Customer Rate** = Repeat Customers / Unique Customers × 100.

Use `customer\_unique\_id`, rather than `customer\_id`, for person-level unique and repeat customer metrics in this project.

## 

## 3\. Delivery KPIs

|KPI|Definition|Reported result|
|-|-|-:|
|Delivered Orders — Delivery Analysis|Delivered orders included in the delivery timestamp population|96,281|
|On-Time Orders|Delivered orders where actual delivery timestamp is on or before estimated delivery timestamp|88,459|
|Late Orders|Delivered orders where actual delivery timestamp is after estimated delivery timestamp|7,822|
|On-Time Delivery Rate|On-time orders / delivery-analysis population × 100|91.88%|
|Late Delivery Rate|Late orders / delivery-analysis population × 100|8.12%|
|Average Delivery Days|Average actual delivery timestamp minus purchase timestamp|12.506901 days|
|Average Delay Days|Reported average delay measure|8.869726 days|

### Supporting formulas

* **Delivery Duration** = actual delivery timestamp − purchase timestamp.
* **On-Time Orders** = count of delivered orders with actual delivery timestamp ≤ estimated delivery timestamp.
* **Late Orders** = count of delivered orders with actual delivery timestamp > estimated delivery timestamp.
* **On-Time Delivery Rate** = On-Time Orders / eligible Delivery Analysis Orders × 100.
* **Late Delivery Rate** = Late Orders / eligible Delivery Analysis Orders × 100.

The on-time and late order counts sum to 96,281. The precise SQL filter for the delivery population and the exact expression/filter used for Average Delay Days should be checked against the analysis script before changing those definitions.

## 

## 4\. Product and seller KPIs

|KPI|Definition|Reported result|Notes|
|-|-|-:|-|
|Product-analysis Item Lines|Count of item rows in product analysis|110,197|Differs from sales-analysis item count|
|Product Revenue|Sum of item `price` grouped by product|Product-level output produced|Use Top 10 for dashboard readability|
|Category Revenue|Sum of item `price` grouped by translated category|Top categories below|Category labels use English translation|
|Seller Revenue|Sum of item `price` grouped by seller|Seller-level output produced|Use Top 10 sellers|
|Unknown Category Item Lines|Product-analysis item rows assigned to `Unknown`|1,537|Review category mapping coverage|

### Top reported categories by revenue

|Product category|Revenue|
|-|-:|
|Health \& Beauty|R$1,233,131.72|
|Watches \& Gifts|R$1,166,176.98|
|Bed, Bath \& Table|R$1,023,434.76|
|Sports \& Leisure|R$954,852.55|
|Computers \& Accessories|R$888,724.61|

## 

## 5\. Customer experience KPIs

|KPI|Definition|Reported result|
|-|-|-:|
|Total Reviews|Count of review records in customer-experience analysis|99,224|
|Average Review Score|Average `review\_score`|4.086420 / 5|
|Five-Star Review Rate|Score-5 reviews / total reviews × 100|57.78%|
|One-Star Review Rate|Score-1 reviews / total reviews × 100|11.51%|
|Reviews with Comments|Review records classified as having a comment|40,950|
|Reviews without Comments|Total reviews − reviews with comments|58,274|
|Average Score — Late Delivery|Average review score for reviews classified as Late|2.566493|
|Average Score — On-Time Delivery|Average review score for reviews classified as On Time|4.293718|

### Review score distribution

|Score|Reviews|Share|
|-:|-:|-:|
|1|11,424|11.51%|
|2|3,151|3.18%|
|3|8,179|8.24%|
|4|19,142|19.29%|
|5|57,328|57.78%|

The delivery-versus-review comparison is descriptive. It does not prove that delivery performance alone caused the difference in review scores.

## 

## 6\. KPI population and reconciliation notes

Two differences must remain visible until resolved:

1. **Delivered orders:** 96,478 in sales analysis versus 96,281 in delivery analysis (difference: 197). The analyses may apply different timestamp or population filters; the exact cause has not been confirmed in the retained evidence.
2. **Item lines:** 112,650 in sales analysis versus 110,197 in product analysis (difference: 2,453). Compare filters and joins before treating these as the same population.

Until these are reconciled, retain the analysis-specific labels rather than presenting the figures as one universal delivered-order or item-line total.

## 

## 7\. Power BI presentation guidance

* Format monetary KPIs as BRL (R$).
* Format rates as percentages.
* Show average review score on a 0–5 scale.
* Label order and item metrics with their population and grain.
* Keep freight separate from item-price revenue.
* Use Top-N views for products and sellers rather than displaying every record.
* Show review counts alongside average review scores to provide sample-size context.

