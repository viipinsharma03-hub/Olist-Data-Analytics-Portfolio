# Data Quality Report

## Project scope

This report records the data-quality checks and analytical results available from the Olist SQL Server project. The SQL workflow checks table row counts, duplicate identifiers, missing values, date validity, order statuses, price anomalies and relationships between tables.

The report distinguishes confirmed results from unresolved reconciliation items. A check is not labelled as passed where the retained execution output does not establish its result.

## 

## 1\. Confirmed checks from the submitted SQL output

### Referential integrity checks

The submitted SQL Server output reported zero unmatched records for each of the following checks:

|Check|Unmatched records|Result|
|-|-:|-|
|Order items without matching orders|0|No unmatched rows in the checked relationship|
|Orders without matching customers|0|No unmatched rows in the checked relationship|
|Order items without matching products|0|No unmatched rows in the checked relationship|
|Order items without matching sellers|0|No unmatched rows in the checked relationship|

These results apply to the specific relationship checks executed in the submitted output. They do not establish that every possible relationship or every column is free of data-quality issues.

### 

### Price checks

The submitted output reported:

|Measure|Result|
|-|-:|
|Highest item price|R$6,735.00|
|Lowest item price|R$0.85|
|Average item price|R$120.653739|
|Highest freight value|R$409.68|
|Average freight value|R$19.9903199|

The query returned zero rows for the displayed invalid item-price/freight check. The output also displayed the 20 highest-priced item records. High values should be treated as outliers for review, not automatically as errors.

### 

### Order statuses

The submitted output reported the following order-status distribution:

|Order status|Orders|Percentage|
|-|-:|-:|
|delivered|96,478|97.02%|
|shipped|1,107|1.11%|
|canceled|625|0.63%|
|unavailable|609|0.61%|
|invoiced|314|0.32%|
|processing|301|0.30%|
|created|5|0.01%|
|approved|2|0.00%|

The same output identified orders without a delivery date by status:

|Order status|Orders without delivery date|
|-|-:|
|shipped|1,107|
|canceled|619|
|unavailable|609|
|invoiced|314|
|processing|301|
|delivered|8|
|created|5|
|approved|2|

The eight delivered-status records without a delivery date warrant attention in delivery analysis. Non-delivered statuses without delivery timestamps are not automatically invalid; their interpretation depends on the order lifecycle.

## 

## 2\. Confirmed analytical results

|Metric|Reported result|
|-|-:|
|Unique customers|93,358|
|Repeat customers|2,801|
|One-time customers|90,557|
|Repeat customer rate|3.00%|
|Sales-analysis revenue|R$13,221,498.11|
|Delivered orders in sales analysis|96,478|
|Average order value|R$137.04|
|Item lines in sales analysis|112,650|
|Item lines in product analysis|110,197|
|Missing item prices|0|
|Negative item prices|0|
|Product-analysis items labelled `Unknown` category|1,537|
|Total reviews|99,224|
|Average review score|4.086420 / 5|
|Reviews with comments|40,950|
|Reviews without comments|58,274|

## 

## 3\. Delivery analysis results

|Metric|Result|
|-|-:|
|Delivered orders in delivery analysis|96,281|
|On-time orders|88,459|
|Late orders|7,822|
|On-time delivery rate|91.88%|
|Late delivery rate|8.12%|
|Average delivery duration|12.506901 days|
|Reported average delay|8.869726 days|

The on-time and late counts reconcile to the delivery-analysis population: 88,459 + 7,822 = 96,281.

## 

## 4\. Review analysis results

|Review score|Number of reviews|Percentage|
|-:|-:|-:|
|1|11,424|11.51%|
|2|3,151|3.18%|
|3|8,179|8.24%|
|4|19,142|19.29%|
|5|57,328|57.78%|
|**Total**|**99,224**|**100.00%**|

|Delivery classification|Reviews|Average review score|
|-|-:|-:|
|Late|7,700|2.566493|
|On Time|88,653|4.293718|

The observed average review score differs between the on-time and late groups. This is a descriptive association and does not establish that delivery timing alone caused the rating difference.

## 

## 5\. Reconciliation items requiring attention

### 

### 5.1 Delivered-order population difference

* Sales analysis: 96,478 delivered orders.
* Delivery analysis: 96,281 delivered orders.
* Difference: 197 orders.

The available results establish the difference but do not establish its cause. Possible causes to inspect in the SQL include timestamp requirements, NULL handling and other population filters. Do not state a cause as fact until the query logic has been compared.

### 

### 5.2 Item-line population difference

* Sales analysis: 112,650 item lines.
* Product analysis: 110,197 item lines.
* Difference: 2,453 item lines.

Compare filters, joins and row inclusion rules in the two scripts. In particular, verify whether joining products or categories excludes rows. The difference is unresolved in the retained evidence.

### 

### 5.3 Delivered orders without a delivery date

The submitted status check identified eight records marked `delivered` without a delivery date. Exclude or handle these records explicitly in delivery-duration calculations and document the rule.

### 

### 5.4 Review and delivery populations

The customer-experience analysis includes 99,224 reviews, while the delivery analysis includes 96,281 delivered orders. These counts have different grains and populations and should not be expected to match directly.

The review analysis includes 7,700 late reviews, compared with 7,822 late orders in delivery analysis. The difference may reflect orders without reviews or join/filter exclusions; the retained output does not prove which explanation applies.

### 

### 5.5 Category translation coverage

The product analysis reports 1,537 item lines assigned to `Unknown`; the customer-experience category output reports 1,533 reviews assigned to `Unknown`. These are different grains. Confirm that the translation join and missing-category handling are intentional.

### 

### 5.6 Monetary precision

Some monetary aggregates were displayed with long decimal tails. For reporting, use an appropriate fixed-precision `DECIMAL` type and apply a documented rounding rule. Keep item price, freight and payment value separate.

## 

## 6\. Checks whose complete raw results are not established here

The SQL workflow includes row counts for all source tables, duplicate-key checks, NULL profiling and date-sequence checks. The retained project evidence does not provide a complete verified result for every one of those checks. This report therefore does not invent table row counts, duplicate counts or NULL totals.

## 

## 7\. Overall assessment

The submitted output confirms zero unmatched rows for the four tested relationships, no rows returned by the displayed invalid price/freight check, and a populated order-status distribution. The analytical results provide a useful basis for the portfolio.

The project still has two important unresolved population differences: 197 delivered orders between sales and delivery analysis, and 2,453 item lines between sales and product analysis. These should be investigated and clearly disclosed before presenting the affected KPIs as fully reconciled.

