![Dashboard Banner](Images/5th_page.png)

# Olist E-Commerce Analytics Project

## Project Overview

This project is an end-to-end e-commerce analytics solution developed using SQL Server, Python, and Power BI.

The objective of the project is to transform raw transactional marketplace data into a structured analytical environment capable of supporting operational analysis, customer intelligence, and executive-level business reporting.

The project combines:

* SQL database design
* Python-based ETL
* Exploratory data analysis (EDA)
* Data cleaning and feature engineering
* Power BI dashboard development
* Business intelligence reporting

---

# Project Workflow

```text
CSV Data Sources (Raw Data Collection)
      ↓
SQL Server Raw Table Creation (Database Setup)
      ↓
Python Data Loading Pipeline (ETL - Extract & Load)
      ↓
SQL Data Cleaning & Transformation (ETL - Transform / Feature Engineering)
      ↓
Python + SQL Exploratory Analysis (EDA)
      ↓
Power BI Data Modeling (Data Modeling & DAX)
      ↓
Interactive Dashboard Development (Data Visualization)
      ↓
Business Insights & Reporting (Business Intelligence)
```

---

# Data Model & Relationships

![Data Model & Relationships](Images/Data_Model_Relationships.png)

The Power BI data model was designed around transactional e-commerce relationships connecting customers, orders, products, sellers, payments, and reviews.

The model supports operational analysis, revenue tracking, customer behavior analysis, delivery performance monitoring, and RFM-based customer segmentation.

---

# Business Questions

This project explores several operational and commercial business questions:

* How reliable is the order fulfillment process?
* How did revenue and order volume evolve over time?
* Which product categories generate the most revenue?
* How does delivery performance affect customer satisfaction?
* Which states contribute the highest marketplace revenue?
* What payment methods do customers prefer?
* How strong is customer retention and repeat purchasing behavior?
* How can customers be segmented using RFM analysis?

---

# Tech Stack

## Database & Data Processing

* Microsoft SQL Server
* T-SQL
* Python
* Pandas
* SQLAlchemy
* PyODBC

## Business Intelligence & Visualization

* Power BI
* Power Query
* DAX

## Development Environment

* Visual Studio Code
* Jupyter Notebook
* SQL Server Management Studio (SSMS)

---

# Dashboard Preview

## 1. Revenue & Orders Dashboard

![Revenue & Orders](Images/1st_page.png)

This dashboard analyzes marketplace growth, revenue trends, seller performance, and category-level sales performance.

---

## 2. Delivery Performance Dashboard

![Delivery Performance](Images/2nd_page.png)

This dashboard focuses on operational delivery efficiency, order status distribution, and delivery timing performance.

---

## 3. Customer Satisfaction Dashboard

![Customer Satisfaction](Images/3rd_page.png)

This dashboard explores customer review behavior, satisfaction distribution, and delivery impact on review scores.

---

## 4. Customer Intelligence Dashboard

![Customer Intelligence](Images/4th_page.png)

This dashboard applies RFM segmentation to analyze customer value, retention patterns, and behavioral differences.

---

## 5. Executive Insights Dashboard

![Executive Insights](Images/5th_page.png)

This dashboard summarizes key operational and commercial insights across the project in an executive-level reporting format.

---

# Exploratory Data Analysis (EDA)

The project includes a dedicated exploratory analysis notebook:

```text
python/Olist_Ecommerce_Operational_Analysis_Final_With_Insights.ipynb
```

The notebook explores:

* Order fulfillment patterns
* Monthly revenue growth
* Product category performance
* Delivery reliability
* Regional revenue concentration
* Review score distribution
* Delivery delay impact
* Payment behavior
* Repeat customer analysis
* RFM customer segmentation

The EDA notebook combines SQL-based analysis, Python visualization, and business interpretation.

---

# Key Analytical Findings

## Order Fulfillment

* 97.02% of orders were successfully delivered.
* Canceled and unavailable orders each represented less than 1% of total orders.
* The marketplace demonstrates strong operational stability overall.

## Revenue Growth

* Revenue and order volume accelerated rapidly throughout 2017.
* Monthly revenue increased from approximately 125K in January 2017 to more than 560K by July 2017.
* Marketplace growth remained consistent across both revenue and transaction volume.

## Product Category Performance

Top-performing categories included:

* Health & Beauty
* Watches & Gifts
* Bed Bath Table
* Sports & Leisure
* Computers & Accessories

These categories generated a substantial share of total marketplace revenue.

## Delivery Performance

* 93.22% of orders were delivered on time or early.
* Late deliveries represented only 6.78% of all orders.
* Delivery performance appears operationally efficient overall.

## Customer Satisfaction

* 57.83% of customers gave the highest possible review score (5).
* Orders delayed by more than 8 days averaged a review score of only 1.69.
* Delivery delays showed a strong negative relationship with customer satisfaction.

## Regional Revenue Concentration

The strongest revenue-generating states were:

1. São Paulo (SP)
2. Rio de Janeiro (RJ)
3. Minas Gerais (MG)

Marketplace revenue is strongly concentrated in southeastern Brazilian states.

## Payment Behavior

* Credit cards represented over 75% of all transactions.
* Boleto payments accounted for approximately 19% of purchases.
* Debit card and voucher usage remained relatively limited.

## Customer Retention

* 96.88% of customers appeared as one-time buyers.
* Only 3.12% of customers completed repeat purchases.

This suggests that customer retention remains a major long-term growth opportunity.

---

# RFM Customer Segmentation

The project applies RFM analysis to classify customers based on:

* Recency
* Frequency
* Monetary Value

Customer segments include:

* Champion
* Loyal
* Potential
* New Customer
* At Risk
* Hibernating
* Lost

The segmentation layer supports customer intelligence and retention-focused business analysis.

---

# SQL Workflow

## 1. Raw Table Creation

```text
sql/01_Create_Raw_Tables.sql
```

This script:

* Creates the `Olist_DB` database
* Builds raw staging tables
* Uses flexible initial data types for CSV ingestion
* Prepares SQL Server for ETL loading

---

## 2. Post-Load ETL & Data Cleaning

```text
sql/02_Post_Load_ETL.sql
```

This script:

* Cleans raw transactional data
* Converts columns into proper data types
* Creates primary and foreign keys
* Adds indexes and relationships
* Prepares analytical tables for reporting

---

## 3. Business Features & Analytical Tables

```text
sql/03_Business_Views_And_Features.sql
```

This script creates:

* Customer-level analytical features
* Frequency metrics
* RFM segmentation support
* High-value / low-satisfaction customer analysis
* Additional Power BI reporting tables

---

# Python Workflow

## Python ETL Pipeline

```text
python/Loading_Data_Into_DataBase.py
```

The Python loader:

* Reads raw CSV files
* Connects to SQL Server
* Loads datasets into SQL tables
* Supports the SQL transformation workflow

Libraries used:

```python
pandas
sqlalchemy
pyodbc
```

---

# Repository Structure

```text
E-commerce_project_olist/
│
├── Images/
│   ├── Data_Model_Relationships.png
│   ├── 1st_page.png
│   ├── 2nd_page.png
│   ├── 3rd_page.png
│   ├── 4th_page.png
│   └── 5th_page.png
│
├── python/
│   ├── Loading_Data_Into_DataBase.py
│   └── Olist_Ecommerce_Operational_Analysis_Final_With_Insights.ipynb
│
├── sql/
│   ├── 01_Create_Raw_Tables.sql
│   ├── 02_Post_Load_ETL.sql
│   └── 03_Business_Views_And_Features.sql
│
├── Power Bi Report/
│   └── Olist_Ecommerce_Dashboard.pbix
│
├── Sources/
│   ├── olist_customers_dataset.csv
│   ├── olist_geolocation_dataset.csv
│   ├── olist_order_items_dataset.csv
│   ├── olist_order_payments_dataset.csv
│   ├── olist_order_reviews_dataset.csv
│   ├── olist_orders_dataset.csv
│   ├── olist_products_dataset.csv
│   ├── olist_sellers_dataset.csv
│   └── product_category_name_translation.csv
│
└── README.md
```

---

# Skills Demonstrated

This project demonstrates:

* SQL database design
* Python programming for data processing and analysis
* ETL pipeline development
* Data cleaning and transformation
* SQL feature engineering
* Exploratory data analysis (EDA)
* Business intelligence reporting
* Power BI dashboard design
* Power Query transformations
* DAX-based reporting
* Customer segmentation (RFM)
* Data storytelling
* Executive-level insight generation

---

# Dataset

Dataset used:

**Olist Brazilian E-Commerce Dataset**

The dataset contains anonymized Brazilian e-commerce transactions including:

* Orders
* Customers
* Products
* Sellers
* Payments
* Reviews
* Geolocation data
* Delivery information
