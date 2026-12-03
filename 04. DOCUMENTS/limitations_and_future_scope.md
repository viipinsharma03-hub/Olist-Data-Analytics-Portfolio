# Limitations and Future Scope

## Why this section matters

This project uses a public dataset and a set of SQL analyses to explore
Olist's e-commerce activity. The results are useful for learning and
business analysis, but there are some limits to what can be concluded
from the available data and the checks completed so far.

I have listed the main points below so that anyone reviewing the project
can understand what the analysis does---and does not---claim.

## Current limitations

### 1. Differences between analysis populations

Two differences remain unresolved in the recorded SQL results:

  Comparison           First analysis    Second analysis         Difference
  ------------------ ---------------- ------------------ ------------------
  Delivered orders      Sales: 96,478   Delivery: 96,281         197 orders
  Item lines           Sales: 112,650   Product: 110,197   2,453 item lines

The available results establish that the counts differ, but they do not
fully establish the reason. Different timestamp requirements, filters,
joins or row-inclusion rules may affect the populations.

Until the SQL logic has been compared and the differences explained, the
figures should keep their analysis-specific labels. They should not be
presented as one universal order or item-line total.

### 2. Delivered-status records without a delivery date

The order-status check identified **eight records marked as `delivered`
without a delivery date**.

These records need an explicit rule in delivery calculations. For
example, the analysis should make clear whether they are excluded from
delivery-duration and on-time calculations or handled in another
documented way.

### 3. Category mapping coverage

The product analysis reported **1,537 item lines** assigned to the
`Unknown` category. The customer-experience category output reported
**1,533 reviews** assigned to `Unknown`.

These figures relate to different types of records, so they are not
directly comparable. The category translation join and the handling of
missing category names should be reviewed to understand how much
analysis is affected by unmapped categories.

### 4. Data-quality checks do not cover every possible issue

The submitted SQL output confirms zero unmatched rows for four tested
relationships and no rows returned by the displayed invalid
price/freight check. These are useful results, but they do not prove
that every table, column or relationship is free of quality problems.

The retained project evidence also does not establish complete results
for every row-count, duplicate-key, NULL-profile and date-sequence
check. For that reason, this report does not claim that all such checks
passed.

### 5. Different tables have different levels of detail

The source tables do not all represent one row per order:

-   An order can have multiple item lines.
-   An order can have multiple payment records.
-   Reviews are review records, while delivery analysis uses eligible
    delivered orders.
-   Geolocation data can contain multiple records for a ZIP prefix.

Joining these tables without considering their level of detail can
duplicate values or change counts. Order counts should use distinct
`order_id` values where appropriate, and geolocation data needs
deliberate aggregation or deduplication before being used as a
one-row-per-ZIP lookup.

### 6. Revenue, freight and payment values are different measures

The reported total revenue is based on item `price`. `freight_value` and
`payment_value` are separate fields and should not be combined with item
revenue without a clearly defined business rule.

The project also notes that some monetary results were displayed with
long decimal tails. Financial reporting should use an appropriate
fixed-precision `DECIMAL` type and a consistent rounding rule.

### 7. Review comparisons do not prove cause and effect

The average review score was higher for the on-time group than for the
late group. This is an observed association in the analysed records. It
does not prove that delivery timing alone caused the difference.

Other factors may also influence a customer's review, and the available
analysis does not isolate those factors.

### 8. Import settings and environment details

The CSV files were imported using SSMS **Tasks → Import Flat File**.
However, the original source-folder path, encoding selection, delimiter
configuration and every column type decision were not retained in the
project evidence.

A person reproducing the project may therefore need to review the import
preview and select appropriate settings for their own SQL Server
environment. The local SQL Server connection used by Power BI may also
need to be updated on another machine.

## Future scope

There are several practical ways this project could be extended.

### 1. Reconcile the SQL analysis populations

Compare the filters, joins and date requirements used by the sales,
delivery and product analyses. Add a reconciliation query that
identifies which specific records account for the 197-order and
2,453-item-line differences.

Once the cause is confirmed, update the relevant documentation and make
the KPI populations clear.

### 2. Expand data-quality checks

Add more systematic checks for:

-   Duplicate identifiers and duplicate business records across relevant
    tables.
-   NULL values in a wider set of important columns.
-   Date sequences and missing timestamps.
-   Unexpected order statuses or invalid field values.
-   Category translation coverage.
-   Row counts before and after important joins.

Record the results so that future reviewers can see which checks were
run and what they found.

### 3. Improve category mapping

Review the source product category codes that do not map to an English
category. Document the treatment of missing or unmapped values and,
where a reliable mapping exists, improve category coverage without
guessing at unknown labels.

### 4. Develop customer-retention analysis

Explore repeat purchasing in more detail. Possible additions include
purchase frequency, time between orders and customer cohorts based on
their first purchase date.

These analyses could help explain the current repeat-customer result
rather than relying on a single repeat-purchase percentage.

### 5. Explore delivery performance in more detail

Break down late deliveries by customer state, seller state, product
category or time period, where the available fields support those
comparisons. This could help identify patterns in the late-delivery
group.

### 6. Extend customer-experience analysis

Explore review-score patterns by category, location and delivery
classification. Any comparison should show the number of reviews behind
the average and avoid implying causation from descriptive results alone.

### 7. Improve the Power BI report

Possible dashboard improvements include:

-   A dedicated customer-experience page for review scores and
    delivery-versus-review comparisons.
-   Clear labels showing which population each KPI represents.
-   Tooltips that explain KPI definitions.
-   Consistent number formats for BRL, percentages and days.
-   A visible note for important data-quality limitations.

### 8. Make the project easier to reproduce

Add clear instructions for creating the database, importing the nine CSV
files, running the SQL scripts in order and updating the Power BI data
source. Where possible, record the actual import settings and the SQL
Server version used.

## Closing note

These limitations do not make the project unusable. They show where the
analysis needs careful interpretation and where further work could make
it stronger. Keeping these points visible is part of presenting the
results responsibly: the goal is not to make every number look perfect,
but to explain what the data supports and what still needs to be
checked.
