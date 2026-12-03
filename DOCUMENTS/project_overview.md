# Olist Brazilian E-Commerce Data Analysis

## About this project

For this project, I wanted to explore what an e-commerce business can
learn from the data it collects every day. I used the Olist Brazilian
E-Commerce Public Dataset from Kaggle and worked with it using SQL
Server and Power BI.

The dataset contains information from different parts of the shopping
process, including orders, products, customers, sellers, payments,
deliveries and customer reviews. Looking at these areas together makes
it possible to build a broader picture of how the marketplace was
performing.

I used **SQL Server and T-SQL** to prepare and analyse the data, and
**Power BI** to present the results in dashboards.

## What I wanted to understand

Rather than focusing on just one number, I wanted to answer a set of
practical business questions:

-   How much revenue was generated from item sales?
-   How did sales change over time?
-   What was the average order value?
-   Which payment methods accounted for the largest payment values?
-   How many customers made purchases, and how many returned to buy
    again?
-   How well did orders arrive compared with their estimated delivery
    dates?
-   Which product categories and sellers generated the most revenue?
-   What did customer ratings suggest about their shopping experience?

These questions helped guide the SQL analysis and the Power BI report.

## Dataset

The project uses the **Olist Brazilian E-Commerce Public Dataset**,
downloaded from Kaggle.

The nine source datasets were provided as CSV files and imported into
Microsoft SQL Server using **SQL Server Management Studio (SSMS) --
Tasks → Import Flat File**.

The source tables cover:

  -------------------------------------------------------------------------
  Table                                 What it contains
  ------------------------------------- -----------------------------------
  `olist_orders_dataset`                Order status and important order
                                        dates

  `olist_order_items_dataset`           Products purchased, sellers, item
                                        prices and freight

  `olist_order_payments_dataset`        Payment methods, instalments and
                                        payment amounts

  `olist_order_reviews_dataset`         Customer review scores and comments

  `olist_customers_dataset`             Customer identifiers and location
                                        details

  `olist_products_dataset`              Product details and category codes

  `olist_sellers_dataset`               Seller identifiers and location
                                        details

  `olist_geolocation_dataset`           ZIP-prefix location information

  `product_category_name_translation`   Mapping from source category names
                                        to English names
  -------------------------------------------------------------------------

The tables do not all represent the same kind of record. For example,
one order can contain several item rows and may also have multiple
payment records. I kept these differences in mind when defining counts
and calculations.

## Tools I used

-   **Kaggle:** to obtain the public dataset.
-   **CSV:** the format of the downloaded source files.
-   **Microsoft SQL Server:** to store and query the data.
-   **SQL Server Management Studio (SSMS):** to manage the database and
    import the CSV files using Import Flat File.
-   **T-SQL:** to check, prepare and analyse the data.
-   **Power BI:** to build report pages and present the findings.
-   **Markdown:** to document the project and make the work easier to
    follow.

## How I approached the project

I followed a step-by-step process:

1.  **Set up the database.** I created the `Olist_Analysis` database in
    SQL Server.
2.  **Imported the source data.** I used SSMS Import Flat File to bring
    the nine CSV datasets into SQL Server.
3.  **Checked the data.** I ran checks for row counts, selected
    duplicate identifiers, missing values, date issues, order statuses,
    unusual prices and freight values, and selected relationships
    between tables.
4.  **Prepared data for analysis.** I created reusable cleaned views so
    that the analysis could use a more consistent structure while
    keeping the original imported tables available.
5.  **Analysed the business areas.** I used SQL to explore sales,
    customers, delivery performance, products, categories, sellers,
    payments and customer reviews.
6.  **Built the Power BI report.** I used the analysis to create report
    pages for the executive overview, sales, customers, delivery and
    products.

## A few headline results

The project documentation records the following results:

  Metric                                  Reported result
  ------------------------------------ ------------------
  Sales-analysis item-price revenue      R\$13,221,498.11
  Delivered orders in sales analysis               96,478
  Average order value                           R\$137.04
  Unique customers                                 93,358
  Repeat customers                                  2,801
  Repeat customer rate                              3.00%
  On-time delivery rate                            91.88%
  Late delivery rate                                8.12%
  Average delivery duration                    12.51 days
  Total reviews                                    99,224
  Average review score                      4.09 out of 5

These figures come from different analysis populations, so they should
be read with the notes in the data-quality report and KPI definitions.
In particular, the sales and delivery analyses do not use exactly the
same delivered-order population.

## What is included in this repository

The repository is intended to contain:

-   SQL scripts for database setup, data-quality checks, cleaning and
    analysis.
-   The Power BI report file.
-   Dashboard screenshots so the report can be previewed without opening
    Power BI.
-   Supporting documents covering the dataset, import process, data
    quality, KPI definitions, findings and project limitations.

The source CSV files are available from the [Olist dataset on
Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).
They are not required to be duplicated in this repository.

## Reproducing the project

To follow the project on another machine:

1.  Download the Olist Brazilian E-Commerce Public Dataset from Kaggle.
2.  Create the `Olist_Analysis` database in SQL Server.
3.  Use SSMS **Tasks → Import Flat File** to import the nine CSV files
    as the source tables.
4.  Check that the imported table and column names match the SQL
    scripts.
5.  Run the SQL scripts in their numbered order, checking each step
    before moving on.
6.  Open the Power BI file and update its data-source connection to the
    local SQL Server database if required.

The exact import wizard settings and source-file paths used originally
were not retained, so those details may need to be selected again during
a fresh import.

## Project note

This is an analytical portfolio project using a public dataset. The
results describe the records and analysis populations available in that
dataset; they should not be treated as a complete picture of every
aspect of Olist's business.

Some differences between analysis populations are still documented for
further investigation. I have kept those notes visible rather than
presenting the figures as if every count had already been reconciled.
