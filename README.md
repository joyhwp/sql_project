# SQL-Based Sales Data Extraction and Analysis

## 1. Project Overview

This project analyzes sales patterns across time and regions using the AdventureWorks data warehouse.

Using SQL Server, I extracted and transformed relevant data from sales, customer, product, and date tables, then integrated them into a single dataset. I subsequently used Python to analyze sales trends and derive business insights.

- **Objective:** Identify temporal and regional sales patterns
- **Database:** AdventureWorksDW
- **Tools:** SQL Server, SSMS, Python (Pandas, Matplotlib, Seaborn)

## 2. Data Structure

Selected four tables relevant to the analysis and extracted the required columns from each.

| Table | Description | Key Information |
|---|---|---|
| FACT_InternetSales | Sales transaction data | Sales amount, order number, date, customer, and product keys |
| DIM_Calendar | Date information | Date, year, month, day of week |
| DIM_Customer | Customer information | Customer name, gender, city |
| DIM_Product | Product information | Product name, category, product attributes |

### Data Relationships

- **FACT_InternetSales:** Central fact table containing sales transactions
- **DIM_Calendar:** Joined using the order date key
- **DIM_Customer:** Joined using the customer key
- **DIM_Product:** Joined using the product key

## 3. SQL Data Extraction & Transformation

Extracted and transformed relevant data from each table based on the analysis requirements.

### ① DIM_Calendar
- Selected relevant date attributes, including date, day, month, quarter, and year
- Used `LEFT()` to generate abbreviated month names
- Filtered records based on the target analysis period

### ② DIM_Customer
- Combined first and last names to create full names
- Used `CASE WHEN` to convert gender codes into descriptive values
- Joined the Geography table using `LEFT JOIN` to retrieve customer city information

### ③ DIM_Product
- Extracted key product attributes, including name, color, size, and model
- Joined Product Subcategory and Product Category tables using `LEFT JOIN`
- Used `ISNULL()` to handle missing product status values

### ④ FACT_InternetSales
- Selected sales amounts, order numbers, and relevant date, customer, and product keys
- Applied `WHERE` conditions to filter the target date range
- Sorted records by order date

## 4. Data Integration

Integrated the four extracted tables into a single dataset using SQL.

- Used the Fact table as the base and joined the Calendar, Customer, and Product tables using `LEFT JOIN`
- Connected tables using order date, customer, and product keys
- Enriched sales transactions with date, customer, and product attributes
- **Final integrated dataset: 60,398 rows**

## 5. Python Data Analysis

Exported the integrated dataset to CSV and conducted further analysis using Python.

### Monthly Sales Analysis
- Visualized monthly sales revenue and order trends
- Correlation between sales revenue and order count: **0.903**
- December 2025 recorded the highest monthly sales, with approximately 1.87 million in revenue and 2,192 orders

### Product Category Analysis
- Compared sales and order patterns across product categories
- Bikes accounted for approximately **96.46% of total revenue**
- Accessories showed relatively high order volume but a low share of total revenue

### Regional Sales Analysis
- Compared total sales revenue and sales per customer across cities
- London ranked first in total sales revenue
- Wollongong ranked first in sales per customer
- Distinguished regional sales performance by examining total revenue and customer-level revenue separately

