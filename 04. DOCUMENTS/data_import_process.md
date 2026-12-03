# Data Import Process

## Project overview

|Attribute|Details|
|-|-|
|Project|Olist Brazilian E-Commerce Data Analysis|
|Source|Olist Brazilian E-Commerce Public Dataset (Kaggle)|
|Source format|CSV|
|Database|`Olist\_Analysis`|
|Database platform|Microsoft SQL Server|
|Import and query interface|SQL Server Management Studio (SSMS)|
|Analysis language|T-SQL|
|Reporting tool|Power BI|

## 

## 1\. Dataset source

The project uses the Olist Brazilian E-Commerce Public Dataset distributed through Kaggle. The source files are CSV datasets describing orders, item lines, payments, reviews, customers, products, sellers, geolocation and product-category translations.

The project uses nine source files/tables:

|Source table|Contents|
|-|-|
|`olist\_orders\_dataset`|Order status and lifecycle timestamps|
|`olist\_order\_items\_dataset`|Products, sellers, item prices and freight within orders|
|`olist\_order\_payments\_dataset`|Payment types, installments and payment values|
|`olist\_order\_reviews\_dataset`|Review scores and customer comments|
|`olist\_customers\_dataset`|Customer identifiers and location attributes|
|`olist\_products\_dataset`|Product attributes and category codes|
|`olist\_sellers\_dataset`|Seller identifiers and location attributes|
|`olist\_geolocation\_dataset`|ZIP-prefix geolocation information|
|`product\_category\_name\_translation`|Portuguese/source category codes and English category names|

## 

## 2\. Import method

The CSV files were imported into Microsoft SQL Server using SQL Server Management Studio (SSMS). The project uses the imported tables as source data for subsequent T-SQL validation, cleaning and analysis.

The retained project record confirms the SSMS import method and the use of the nine source tables. It does not preserve every Import Flat File / Import Data wizard setting, source-directory path, encoding selection, delimiter configuration or per-column type mapping. Those implementation details are therefore not represented as confirmed facts in this document.

## 

## 3\. SQL project execution sequence

Run the project scripts in the following order:

|Step|SQL file|Purpose|
|-:|-|-|
|1|`01\_database\_setup.sql`|Database and source-table setup|
|2|`02\_data\_quality\_checks.sql`|Inspect imported data quality|
|3|`03\_data\_cleaning.sql`|Prepare cleaned objects and reusable analytical structures|
|4|`04\_sales\_analysis.sql`|Revenue, orders, average order value, geography and payments|
|5|`05\_customer\_analysis.sql`|Customer counts, repeat purchasing and customer geography|
|6|`06\_delivery\_analysis.sql`|Delivery duration and on-time/late performance|
|7|`07\_product\_analysis.sql`|Product, category and seller performance|
|8|`08\_customer\_experience\_analysis.sql`|Reviews, ratings, comments and delivery experience|

## 

## 4\. Import validation

After importing the source files, validate the following before proceeding:

* All nine expected source tables exist in `Olist\_Analysis`.
* Table and column names are consistent with the SQL scripts.
* Identifier columns used in joins have compatible types.
* Date/time fields can be interpreted as date/time values.
* Price, freight and payment fields are numeric.
* The category translation table contains both `product\_category\_name` and `product\_category\_name\_english`.
* Row counts and key data-quality checks have been reviewed.
* The analysis scripts execute against the intended source or cleaned objects.

## 

## 5\. Data preservation and reproducibility

Keep the original imported source tables unchanged wherever possible. Perform transformations in separate cleaned tables, views or other explicitly named analytical objects. This preserves a reference point for comparing source and transformed data.

For reproducibility on another machine, retain the original Kaggle dataset reference, the nine CSV files, the SQL scripts and this documentation in the project repository. If exact import recreation is required, record the source file paths, encoding, delimiter, header setting and column type decisions from the actual SSMS import configuration.

## 

## 6\. Known development note: category translation

During development, the `clean\_products` procedure returned:

`Invalid column name 'product\_category\_name\_english'.`

The category mapping table contains `product\_category\_name` and `product\_category\_name\_english`. The English label should be selected from the translation table after joining it to the products table using `product\_category\_name`. It should not be referenced as though it were a native column of `olist\_products\_dataset`.

## 

## 7\. Source and currency conventions

* The source dataset represents Brazilian e-commerce activity.
* Monetary values are documented in Brazilian real (BRL / R$).
* Item `price`, `freight\_value` and payment `payment\_value` are separate measures and should not be silently combined.

