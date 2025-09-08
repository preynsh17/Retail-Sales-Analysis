# Retail Sales Analysis Project Using Python and SQL

## Project Overview

In this project, I performed an end-to-end analysis of a retail orders dataset to uncover key business insights. I managed the entire data pipeline, starting from acquiring the raw data using the Kaggle API to loading the cleaned data into a SQL Server database for in-depth analysis.

The primary goal was to answer critical business questions by leveraging the power of Python for data manipulation and SQL for complex querying. This project showcases my ability to handle data from its raw state to generating actionable insights.

---

## Tech Stack

* **Language:** Python, SQL
* **Libraries:** Pandas (for data cleaning), SQLAlchemy (for database connection)
* **Database:** Microsoft SQL Server
* **Tools:** Kaggle API, VS Code

---

## Project Walkthrough

### 1. Data Sourcing and ETL

I began by acquiring the 'retail-orders' dataset directly from Kaggle using their API, automating the data retrieval process. The raw CSV data contained inconsistencies like 'Not Available' and 'unknown' values, which I handled upon loading it into a Pandas DataFrame.

### 2. Data Cleaning and Transformation with Pandas

Data integrity is crucial, so I performed several key transformations:
* **Standardized Columns:** I converted all column names to lowercase and replaced spaces with underscores (`list_price`, `cost_price`) for easy and consistent querying.
* **Feature Engineering:** I created a new `profit` column by calculating the difference between `sale_price` and `cost_price` to enable profitability analysis.
* **Data Type Correction:** I converted the `order_date` column from a generic object to a `datetime` format, which is essential for time-series analysis.
* **Pruning the Data:** I dropped columns that were irrelevant to my analysis (`list_price`, `discount_percent`), ensuring the final dataset was clean and focused.

### 3. Loading Data into SQL Server

With the data cleaned, I established a connection to my SQL Server instance using the **SQLAlchemy** library. I then efficiently loaded the entire Pandas DataFrame into a new SQL table named `df_orders`, seamlessly transitioning from a Python environment to a robust database environment.

### 4. SQL Analysis & Key Insights

Once the data was in SQL Server, I wrote a series of complex queries to answer key business questions. I used advanced SQL functions, including window functions like `ROW_NUMBER()`, to derive the following insights:

* **Top 10 Revenue-Generating Products:** Identified the most valuable products in the catalog.
* **Top 5 Selling Products by Region:** Analyzed regional performance to understand geographic customer preferences.
* **Month-over-Month Sales Growth (2022 vs. 2023):** Calculated and compared sales trends to track business growth.
* **Peak Sales Month for Each Category:** Determined seasonality and peak performance periods for different product categories.
* **Sub-Category with Highest Profit Growth:** Pinpointed the sub-category showing the most significant increase in profitability year-over-year.

---

## Skills Demonstrated

This project showcases my proficiency in:
* **ETL (Extract, Transform, Load):** Managing the complete data pipeline from extraction (Kaggle API) and transformation (Pandas) to loading (SQL Server).
* **Data Cleaning & Manipulation:** Using Pandas to handle missing values, standardize schemas, and perform feature engineering.
* **Advanced SQL Querying:** Writing complex queries with joins, aggregations, and window functions to extract meaningful insights.
* **Database Management:** Interfacing with a SQL database from a Python environment using tools like SQLAlchemy.
* **Data-Driven Problem Solving:** Translating business questions into technical queries and delivering clear, analytical answers.