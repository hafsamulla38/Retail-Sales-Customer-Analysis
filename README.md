# Retail Sales & Customer Performance Analysis

## Project Overview

Retail Sales & Customer Performance Analysis is a Data Analytics / Data Science internship project focused on understanding retail business performance through data analysis.

The project aims to analyze sales transactions, customer purchasing patterns, product performance, profitability and regional sales trends.

It follows the data analytics process, including business requirement analysis, dataset understanding, data cleaning, data transformation, exploratory data analysis (EDA), SQL analysis and KPI development.

The project demonstrates how raw retail data can be converted into meaningful business information to support better decision-making.

## Project Details

- **Project Title:** Retail Sales & Customer Performance Analysis
- **Project Type:** Data Analytics / Data Science Internship Project
- **Prepared By:** Hafsa Mulla
- **Report Date:** 22 October 2026

## Business Problem

Retail businesses generate large amounts of sales and customer data. However, raw data alone does not provide a clear understanding of business performance.

Management needs answers to questions such as:

- What is the total revenue and profit?
- How many orders and customers are recorded?
- Which products and categories contribute the most revenue?
- Which regions perform well or poorly?
- How does sales performance change over time?
- Which customers contribute significant revenue?
- Which areas may require further investigation?

This project uses data analytics techniques to organize and analyze retail data to answer these business questions.

## Project Objectives

1. Understand business requirements and stakeholder needs.
2. Inspect and understand the retail dataset.
3. Identify missing values, duplicate records and data-quality issues.
4. Clean and transform the dataset.
5. Perform exploratory data analysis.
6. Use SQL to analyze sales, customers and product performance.
7. Calculate important business KPIs.
8. Prepare data for Power BI dashboard development.
9. Identify meaningful business insights from actual analytical results.
10. Prepare practical, evidence-based business recommendations.

## Dataset Description

The project uses a structured retail sales dataset.

**Dataset files referenced in the project report:**

- `retail_sales.csv` – Initial dataset.
- `transformed_retail_sales.csv` – Processed dataset, where applicable.

The dataset is intended to support analysis of:

- Order information
- Customer information
- Product information
- Product categories
- Regional sales
- Quantity
- Revenue
- Profit
- Order dates

The exact dataset dimensions and field names should be taken from the executed dataset-understanding notebook.

**Note:** The original company-provided dataset should not be uploaded publicly without permission.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data analysis and processing |
| Pandas | Data manipulation and cleaning |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| SQL / MySQL | Business queries and data analysis |
| Power BI | Business intelligence and dashboards |
| DAX | KPI calculations and measures |
| Jupyter Notebook | Interactive analysis |
| Git and GitHub | Version control and project management |

## Project Workflow

### 1. Business Requirement Analysis
Identified the business problem, project objectives, stakeholder requirements and important business questions.

### 2. Dataset Understanding
Inspected the dataset structure, columns, data types, sample records and data quality.

### 3. Data Cleaning
Worked on identifying missing values, duplicate records, inconsistent text values and incorrect data types.

### 4. Data Transformation
Prepared the data for analysis by standardizing fields, handling dates and converting numerical columns into suitable formats.

### 5. Exploratory Data Analysis (EDA)
Used statistical summaries and visualizations to understand sales patterns, customer behaviour, product performance and regional trends.

### 6. SQL Analysis
Used SQL concepts such as SELECT, WHERE, GROUP BY, HAVING, ORDER BY, aggregate functions, joins and window functions to investigate business questions.

### 7. KPI Development
Defined important business performance indicators to measure revenue, profit, orders, customers and profitability.

### 8. Power BI Dashboard Development
Planned dashboard development to present important business KPIs and sales performance in an interactive format. The final dashboard implementation and validation should be documented separately once completed.

## Key Performance Indicators (KPIs)

The following KPI values were recorded during the earlier project analysis:

| KPI | Recorded Value |
|---|---:|
| Total Revenue | ₹20,35,433 |
| Total Profit | ₹3,64,937.65 |
| Total Orders | 120 |
| Total Customers | 38 |
| Average Order Value | ₹16,961.94 |
| Profit Margin | 17.93% |

**Note:** These are previously recorded figures and should be verified against the final executed Python and SQL outputs before being treated as final results.

### KPI Formulas

- **Total Revenue** = Sum of Sales
- **Total Profit** = Sum of Profit
- **Total Orders** = Count of Distinct Order IDs
- **Total Customers** = Count of Distinct Customer IDs
- **Average Order Value** = Total Revenue / Total Orders
- **Profit Margin** = (Total Profit / Total Revenue) × 100

## Project Folder Structure

The project resources are organized into folders based on their purpose.

```text
Retail_Sales_Customer_Performance_Analysis/
│
├── README.md
├── requirements.txt
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   ├── Dataset_Understanding.ipynb
│   ├── Data_Cleaning.ipynb
│   ├── Exploratory_Data_Analysis.ipynb
│   ├── Statistical_Analysis.ipynb
│   └── SQL_Analysis.ipynb
│
├── src/
│   └── Python_Scripts/
│
├── reports/
│   ├── Business_Requirement_Document.docx
│   ├── Data_Dictionary.xlsx
│   ├── Data_Cleaning_Log.xlsx
│   └── Analysis_Reports/
│
├── visualizations/
│
└── Presentation/
```

*This is a reference structure. Update folder and file names to match the actual files included in your GitHub repository.*

## Challenges and Learnings

During this project, I gained practical experience in:

- Understanding real-world business requirements.
- Working with structured datasets.
- Identifying and handling data-quality issues.
- Understanding appropriate data types and transformations.
- Performing exploratory data analysis.
- Writing SQL queries for business analysis.
- Calculating KPIs using appropriate aggregation methods.
- Understanding the importance of accurate joins and distinct counts.
- Organizing project documentation and analysis files.

## Future Scope

The project can be extended through:

1. Completing and validating interactive Power BI dashboards.
2. Automating data cleaning and transformation.
3. Adding more business data, such as inventory, discounts and returns.
4. Performing customer cohort and repeat-purchase analysis.
5. Exploring sales forecasting where sufficient historical data is available.
6. Establishing regular KPI monitoring.
7. Improving documentation with final analytical findings and recommendations.

## Conclusion

The Retail Sales & Customer Performance Analysis project provides practical experience in applying data analytics techniques to a retail business problem.

It demonstrates the importance of data understanding, data cleaning, transformation, exploratory analysis, SQL queries and KPI development.

The project helps build practical skills in Python, Pandas, SQL, data visualization, business analysis and reporting.

## Author

**Hafsa Mulla**

Data Analytics / Data Science Project

**Tools:** Python | Pandas | NumPy | SQL | Power BI | DAX | Matplotlib | Seaborn | GitHub