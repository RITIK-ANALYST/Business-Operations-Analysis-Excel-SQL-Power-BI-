# Business-Operations-Analysis-Excel-SQL-Power-BI-
Business Operations Analysis

Project Overview

This project focuses on analyzing business operations data using SQL and Power BI. The objective is to clean, validate, transform, and analyze business data to generate meaningful insights related to sales performance, products, customers, and employees.

The project covers the complete analytics workflow, starting from data preparation in Excel, database creation in SQL, advanced SQL analysis, and dashboard development in Power BI.

---
## Key Findings
- Total Revenue: ₹12M
- Top Customer generated ₹1.6M revenue.
- Laptop category generated the highest revenue.
- Average employee salary was ₹55.75K.
- Highest Revenue Generated in the Jaipur city and Lowest Salary Generated in Bhopalcity.
- Every Year January Month Have Heighest sales.

Dataset Information

The project uses six business-related tables:

1. Customers
2. Products
3. Orders
4. Order_Details
5. Employees
6. Departments

These tables were imported into SQL using CSV files generated from cleaned Excel data.

---

Data Preparation Process

Excel Data Preparation

The raw dataset was first imported into Microsoft Excel.

The following data cleaning activities were performed:

- Checked for null values
- Removed duplicate records
- Verified data consistency
- Prepared data for SQL analysis
- Converted individual tables into separate CSV files

SQL Data Import

After cleaning, each table was exported as a CSV file and imported into SQL for further analysis.

---

Database Validation

Before performing analysis, several validation checks were conducted:

Data Quality Checks

- Row Count Validation
- Null Value Detection
- Null Value Handling and Removal
- Duplicate Record Detection
- Duplicate Record Removal
- Data Verification

Relationship Validation

Relationships between tables were verified to ensure accurate joins and analysis.

Examples include:

- Customers → Orders
- Orders → Order_Details
- Products → Order_Details
- Employees → Departments

---

SQL Analysis

The project includes multiple categories of SQL analysis.

1. Basic Analysis

Basic SQL queries were used to explore the dataset and understand business information.

Examples:

- Total customers
- Total products
- Total orders
- Employee records
- Department summaries

2. Analysis Using Joins

Different join operations were used to combine data from multiple tables.

Examples:

- Customer order analysis
- Product sales analysis
- Employee department mapping
- Order transaction analysis

3. Analysis Using CTEs (Common Table Expressions)

CTEs were used to simplify complex analytical queries and improve readability.

Examples:

- Aggregated sales calculations
- Customer performance analysis
- Department-level analysis

4. Analysis Using Subqueries

Subqueries were used to perform nested calculations and filtering.

Examples:

- Above-average sales analysis
- Customer purchase behavior
- Product performance evaluation

5. Analysis Using Window Functions

Window functions were used for advanced business analysis.

Examples:

- Ranking products by sales
- Running totals
- Department-wise employee rankings
- Sales trend analysis
- Cumulative calculations

---

Power BI Dashboard

After SQL analysis, Power BI was used to create interactive dashboards for business reporting.

Dashboard 1: Employee Analysis Dashboard

Key Features:

- Employee overview
- Department-wise employee distribution
- Employee performance insights
- Workforce analysis

Dashboard 2: Monthly Sales Analysis Dashboard

Key Features:

- Monthly sales trends
- Revenue analysis
- Product performance tracking
- Sales performance monitoring

Dashboard screenshots are included in the repository.

---

Tools Used

- Microsoft Excel
- MySQL
- Power BI
- CSV Files

---

Project Workflow

Raw Excel Data
→ Data Cleaning
→ Null Value Checks
→ Duplicate Removal
→ CSV Conversion
→ SQL Import
→ Database Validation
→ SQL Analysis
→ Power BI Dashboard Development
→ Business Insights

---

Repository Structure

Business-Operations-Analysis

├── Dataset

├── SQL Queries

│ ├── Data_Validation.sql

│ ├── Basic_Analysis.sql

│ ├── Joins_Analysis.sql

│ ├── CTE_Analysis.sql

│ ├── Subquery_Analysis.sql

│ └── Window_Functions_Analysis.sql

├── PowerBI Dashboard

│ └── Business_Operations_Dashboard.pbix

├── Screenshots

│ ├── Employee_Dashboard.png

│ └── Monthly_Sales_Dashboard.png
      etc.

└── README.md

---

Key Learning Outcomes

Through this project, I developed practical experience in:

- Data Cleaning
- Data Validation
- SQL Query Writing
- Joins
- CTEs
- Subqueries
- Window Functions
- Data Analysis
- Dashboard Development
- Business Reporting
- Power BI Visualization

---

Author
RITIK TIWARI
Business Operations Analysis Project

Developed as a portfolio project to demonstrate SQL, Excel, and Power BI skills for Data Analyst and Business Analyst roles.
