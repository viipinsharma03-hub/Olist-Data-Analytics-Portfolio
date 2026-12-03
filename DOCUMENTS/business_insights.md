# Business Insights

## What stood out in the Olist data

After exploring the Olist e-commerce data with SQL, I pulled together a
few findings that help describe sales, customers, delivery performance,
products and customer reviews.

I have kept the figures tied to the analysis in which they were
calculated. Some SQL analyses use slightly different filters or
populations, so the numbers should not all be treated as if they came
from one identical group of records.

## 1. Sales performance

The sales analysis reported **R\$13.22 million in item-price revenue**
across **96,478 delivered orders**. The reported average order value was
**R\$137.04**.

A useful distinction in this project is that item price, freight and
payment value are separate measures. The revenue figure is based on item
`price`; freight has not been silently added to it, and payment totals
are not used as a substitute for item revenue.

The payment analysis also showed that credit cards accounted for the
largest reported payment value:

  Payment type     Reported payment value
  -------------- ------------------------
  Credit card            R\$12,101,094.88
  Boleto                  R\$2,769,932.58
  Voucher                   R\$343,013.19
  Debit card                R\$208,421.12

**What this tells us:** Item sales represent a sizeable volume of
marketplace activity, and credit card payments make up the largest
payment-value group in the analysed records. Payment values and item
revenue measure different things, so they should be presented
separately.

## 2. Customer behaviour

The customer analysis identified **93,358 unique customers**. Of these,
**2,801 were repeat customers**, while **90,557 were one-time
customers**.

That gives a reported repeat customer rate of **3.00%**.

For person-level customer metrics, the project uses `customer_unique_id`
rather than `customer_id`. This matters because the two fields represent
different customer-record concepts in the source data.

**What this tells us:** Repeat purchasing is a relatively small part of
the customer population in this analysis. It may be worth exploring
customer retention and repeat-purchase behaviour further, but the 3.00%
figure alone does not explain why customers did or did not return.

## 3. Delivery performance

The delivery analysis included **96,281 delivered orders** with the
timestamp information required for the calculation.

  Delivery measure                  Result
  --------------------------- ------------
  On-time orders                    88,459
  Late orders                        7,822
  On-time delivery rate             91.88%
  Late delivery rate                 8.12%
  Average delivery duration     12.51 days
  Reported average delay         8.87 days

The on-time and late order counts add up to the delivery-analysis
population of 96,281.

**What this tells us:** Most orders in the delivery-analysis population
were recorded as arriving on or before the estimated delivery date.
However, the late-order group is still worth examining because delivery
performance can be an important part of the customer experience.

## 4. Product and category performance

The product analysis reported the following five leading categories by
revenue:

  Product category            Reported revenue
  ------------------------- ------------------
  Health & Beauty              R\$1,233,131.72
  Watches & Gifts              R\$1,166,176.98
  Bed, Bath & Table            R\$1,023,434.76
  Sports & Leisure               R\$954,852.55
  Computers & Accessories        R\$888,724.61

**What this tells us:** Health & Beauty was the highest-revenue category
among the categories shown in the report, followed by Watches & Gifts
and Bed, Bath & Table. These results provide a starting point for
looking more closely at category mix and product performance.

The product analysis also assigned **1,537 item lines** to an `Unknown`
category. That is a data-mapping point to keep in mind when interpreting
category results.

## 5. Customer reviews

The customer-experience analysis included **99,224 reviews**, with an
average review score of **4.09 out of 5**.

The review distribution was:

    Review score   Number of reviews    Share
  -------------- ------------------- --------
          1 star              11,424   11.51%
         2 stars               3,151    3.18%
         3 stars               8,179    8.24%
         4 stars              19,142   19.29%
         5 stars              57,328   57.78%

The analysis also compared review scores for orders classified by
delivery timing:

  Delivery classification     Reviews   Average review score
  ------------------------- --------- ----------------------
  Late                          7,700                   2.57
  On Time                      88,653                   4.29

**What this tells us:** Five-star reviews made up the largest share of
the review records. The average score was also higher in the on-time
group than in the late group. This is a descriptive relationship in the
analysed data; it does not prove that delivery timing alone caused the
difference in ratings.

## 6. Data-quality observations that matter when reading the results

A few checks are especially useful context for these findings:

-   The four tested relationships---items to orders, orders to
    customers, items to products and items to sellers---returned zero
    unmatched records.
-   The displayed invalid item-price/freight check returned no rows.
-   The order-status output showed 96,478 delivered-status orders in the
    sales-analysis population.
-   Eight records marked as delivered did not have a delivery date.
-   The sales analysis and delivery analysis differ by 197 delivered
    orders.
-   The sales analysis and product analysis differ by 2,453 item lines.

These differences are documented in more detail in
`data_quality_report.md`. They should be considered when comparing
dashboard figures across pages.

## Overall takeaway

The analysis gives a useful view of the marketplace across several
business areas: sales, customer activity, delivery performance, product
categories and customer feedback. It also shows why checking data
definitions and analysis populations matters. A KPI is only meaningful
when its calculation and the records included in it are clear.
