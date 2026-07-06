# Cloud-Based Retail Sales Analytics Pipeline

## Project Overview

This project implements an end-to-end cloud-based retail analytics
pipeline using AWS services and Power BI.

The solution processes more than 500,000 retail transaction records
through a layered cloud architecture.

Raw CSV data is stored in Amazon S3, cataloged using AWS Glue,
transformed through a Visual ETL pipeline, converted into Parquet,
queried using Amazon Athena, and visualized through an interactive
Power BI dashboard.

The project focuses on both data engineering and business analytics,
including data quality validation, sales trend analysis, customer
analysis, product performance analysis, revenue concentration, and
RFM customer segmentation.

## Architecture

<img width="676" height="242" alt="architecture flow" src="https://github.com/user-attachments/assets/28739152-c89b-4340-93a1-fd2eb3d0b906" />

Raw CSV
→ Amazon S3 Raw Zone
→ AWS Glue Crawler
→ Glue Data Catalog
→ AWS Glue Visual ETL
→ S3 Processed Parquet Zone
→ Processed Data Catalog
→ Amazon Athena
→ Analytical Views
→ Power BI Dashboard

## Technology Stack

- Amazon S3
- AWS Glue
- AWS Glue Data Catalog
- AWS Glue Visual ETL
- Apache Spark
- Apache Parquet
- Amazon Athena
- SQL
- Power BI
- DAX
- ODBC
- GitHub

## ETL Pipeline

<img width="903" height="99" alt="ETL Pipeline(Glue)" src="https://github.com/user-attachments/assets/59eb499d-2312-4fbe-9b65-ec44b64c6c20" />


The AWS Glue Visual ETL pipeline performs the following transformations:

1. Removes exact duplicate transaction records.
2. Filters invalid customer identifiers.
3. Retains positive sales transactions.
4. Standardizes analytical column names.
5. Converts transaction dates into timestamps.
6. Calculates line-level revenue.
7. Creates year and month features.
8. Writes the processed dataset to Amazon S3 in Parquet format.

## Business Questions

The analysis answers questions including:

- What is the overall revenue performance?
- How does revenue change over time?
- What is the month-over-month growth rate?
- Which countries generate the highest revenue?
- Which products generate the most revenue?
- Who are the highest-value customers?
- How concentrated is revenue among customers?
- What is the repeat-customer rate?
- How frequently do customers purchase?
- Which products contribute most of the revenue?
- What customer groups are identified through RFM analysis?

## Dashboard Pages

### Executive Overview

Provides management-level KPIs and overall sales trends.

Key metrics:

- Total Revenue
- Total Orders
- Total Customers
- Units Sold
- Average Order Value

### Sales & Market Analysis

Analyzes:

- Monthly sales trends
- Month-over-month growth
- Country revenue
- Market contribution
- Country-level average order value

### Product Performance

Analyzes:

- Top products by revenue
- Top products by sales volume
- Revenue versus volume
- Product revenue contribution
- Product performance ranking

### Customer & RFM Analysis

Analyzes:

- Customer value
- Purchase frequency
- Recency
- Monetary contribution
- Customer segments
- High-value customers
- At-risk customers

## Data Architecture

The project follows a layered architecture:

### Raw Layer

Stores the original source dataset without modifying the source data.

### Processed Layer

Contains cleaned and transformed sales data in Parquet format.

### Analytical Layer

Uses Athena SQL queries and reusable analytical views.

### Presentation Layer

Uses Power BI for interactive reporting and business decision support.

## Key Learning Outcomes

This project demonstrates:

- Building an AWS-based analytics pipeline
- S3 data lake organization
- Metadata management with Glue Data Catalog
- Visual ETL pipeline development
- Spark-based data transformation
- CSV-to-Parquet conversion
- Serverless SQL analytics with Athena
- SQL CTEs and window functions
- Customer RFM segmentation
- Power BI data modeling
- DAX measure development
- Business-focused dashboard design
