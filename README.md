# Olist E-Commerce Data Analysis \| SQL Server & Power BI

This project started with a simple question: what can an e-commerce
business learn from its order data?

I used the Olist Brazilian E-Commerce Public Dataset to explore sales,
customers, products, delivery performance and customer reviews. I worked
with SQL Server for the data preparation and analysis, then used Power
BI to turn the results into an interactive report.

The aim was to build a practical data analytics project from start to
finish --- from importing the source files and checking data quality to
writing SQL queries and presenting the findings in dashboards.

## Project at a glance

  ---------------------------------------------------------------------------------------------------------
  Item                                Details
  ----------------------------------- ---------------------------------------------------------------------
  Dataset                             Olist Brazilian E-Commerce Public Dataset

  Data source                         [Kaggle -- Brazilian E-Commerce Public Dataset by
                                      Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

  Database                            SQL Server

  SQL environment                     SQL Server Management Studio (SSMS)

  Visualisation                       Microsoft Power BI

  Project type                        E-commerce sales and performance analysis
  ---------------------------------------------------------------------------------------------------------

## What I worked on

I imported the dataset's CSV files into SQL Server using the **Import
Flat File** option in SSMS. After setting up the database, I ran data
quality checks and prepared the data for analysis.

The SQL work covers the following areas:

-   Database setup and initial data checks
-   Data quality checks
-   Data cleaning and preparation
-   Sales performance
-   Customer analysis
-   Delivery performance
-   Product and category analysis
-   Customer experience and review analysis

The analysis was then brought into Power BI, where I created report
pages to make the results easier to explore.

## Dashboards

The Power BI report contains five main pages:

1.  **Executive Overview** -- a high-level view of the business and its
    key performance indicators.
2.  **Sales Performance** -- sales trends and performance across the
    available data.
3.  **Customer Analysis** -- customer activity and repeat-purchase
    behaviour.
4.  **Delivery Performance** -- delivery duration and on-time versus
    late delivery performance.
5.  **Product Analysis** -- product and category performance.

The report also includes hidden tooltip pages used to provide additional
context within visuals.

> Add screenshots of the report in the `Screenshots/` folder and link
> them here once the final images are in the repository.

## A few findings

These are some of the results returned by the SQL analysis:

-   Total item revenue was approximately **R\$13.22 million**.
-   The sales analysis included **96,478 delivered orders**.
-   Average order value was approximately **R\$137.04**.
-   The customer analysis identified **93,358 unique customers**. Of
    these, **2,801** were repeat customers, giving a repeat-customer
    rate of approximately **3.00%**.
-   In the delivery analysis, **91.88%** of the analysed delivered
    orders were on time, while **8.12%** were late.
-   Average delivery duration in that analysis was approximately **12.51
    days**.
-   The average review score was approximately **4.09 out of 5**.
-   Credit card payments accounted for the largest payment value among
    the payment methods analysed.

The figures above are taken from their respective SQL analysis outputs.
Some queries use different filters or levels of detail, so the figures
should not automatically be treated as if they all come from one
identical reporting population.

## Repository structure

The repository is organised so that the SQL work, Power BI report and
supporting documentation are easy to find.

``` text
Olist-SQL-PowerBI-Portfolio/
│
├── README.md
│
├── SQL/
│   ├── 01_database_setup.sql
│   ├── 02_data_quality_checks.sql
│   ├── 03_data_cleaning.sql
│   ├── 04_sales_analysis.sql
│   ├── 05_customer_analysis.sql
│   ├── 06_delivery_analysis.sql
│   └── 07_product_analysis.sql
│
├── PowerBI/
│   └── Olist_Portfolio.pbix
│
├── Documents/
│   ├── data_dictionary.md
│   ├── data_import_process.md
│   ├── data_quality_report.md
│   ├── kpi_definitions.md
│   ├── project_overview.md
│   ├── business_insights.md
│   └── limitations_and_future_scope.md
│
├── Screenshots/
│
├── .gitignore
└── LICENSE
```

The structure above reflects the main files prepared for this project.
If the customer experience analysis is maintained as a separate SQL
script, add it to the `SQL/` folder and update this list to match the
final repository.

## Tools used

-   **SQL Server** -- database storage, data checks, cleaning and
    analysis.
-   **SQL Server Management Studio (SSMS)** -- importing the CSV files
    and running SQL scripts.
-   **Microsoft Power BI** -- building the report pages and visualising
    the analysis.
-   **Markdown** -- documenting the project, data and findings.

## Dataset and setup

The project uses the public Olist dataset available on Kaggle. Download
the dataset from the link above before running the SQL scripts.

The CSV files were imported into SQL Server through SSMS using **Tasks →
Import Flat File**. The database used for the project is named
`Olist_Analysis`.

To explore the project:

1.  Download the dataset from Kaggle.
2.  Import the required CSV files into SQL Server and create or use the
    `Olist_Analysis` database.
3.  Open the SQL scripts in SSMS and run them in numerical order,
    checking the database and table names against your own setup.
4.  Open the `.pbix` report in Power BI Desktop.
5.  If prompted, update the data source settings so the report points to
    your local SQL Server instance and database.

The Power BI file may need its data source connection updated on another
computer. The report is not guaranteed to refresh until those local
connection settings are configured.

## Data quality and interpretation notes

I included checks for key relationships and some important numeric
fields. The checks recorded no unmatched rows for the tested
relationships between order items and orders, customers, products and
sellers. The tested item-price and freight validation query also
returned no invalid rows.

A few points are worth keeping in mind when interpreting the results:

-   The sales analysis reported **96,478** delivered orders, while the
    delivery analysis used **96,281** delivered orders. These are
    query-specific results and have not been fully reconciled.
-   The sales analysis reported **112,650** item lines, while the
    product analysis reported **110,197**. This difference also remains
    to be investigated.
-   Eight orders marked as delivered did not have a delivery date in the
    checked data.
-   The review-score comparison between on-time and late deliveries is
    descriptive. It does not, by itself, prove that delivery timing
    caused a particular review score.
-   Payment data can contain more than one payment record for an order.
    Order counts should therefore use distinct order IDs where
    appropriate.
-   Customer-level repeat-purchase analysis uses `customer_unique_id` to
    represent customers across orders.

More detail is available in `Documents/data_quality_report.md`,
`Documents/kpi_definitions.md` and
`Documents/limitations_and_future_scope.md`.

## Project documentation

The `Documents/` folder contains supporting notes for anyone who wants
to understand how the project was put together:

-   `data_import_process.md` -- how the source CSV files were brought
    into SQL Server.
-   `data_dictionary.md` -- an overview of the dataset tables and
    fields.
-   `data_quality_report.md` -- checks performed and the findings
    recorded.
-   `kpi_definitions.md` -- the meaning and calculation context of the
    main metrics.
-   `project_overview.md` -- the project background, goals and workflow.
-   `business_insights.md` -- key findings from the analysis.
-   `limitations_and_future_scope.md` -- known limitations and possible
    next steps.

## Limitations and possible next steps

This is a portfolio analysis of a public dataset, not a live business
reporting system. The results depend on the source data and the filters
used in each query.

If I continue developing the project, I would focus on reconciling the
differences between the sales and delivery results, reviewing the
item-line difference between sales and product analysis, expanding the
data quality checks, and testing the report refresh process on a
separate SQL Server setup.

## A note

I built this project to practise the kind of work involved in a data
analyst role: understanding a dataset, checking its reliability, asking
business questions, analysing the results and communicating what the
numbers show. The SQL scripts, Power BI report and documentation are
included to make that process easier to follow.
