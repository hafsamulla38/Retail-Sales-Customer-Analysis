#Step 1 — Select the database
USE retail_analysis;
#Step 2 — Check the tables
SHOW TABLES;
#Step 3 — Check the table columns
DESCRIBE retail_sales_data;
#Step 4 — Check the number of records
SELECT COUNT(*) AS total_rows FROM retail_sales_data;
#Step 5 — Check whether local file loading is enabled
SHOW VARIABLES LIKE 'local_infile';
#Step 6 — Import the CSV file
LOAD DATA LOCAL INFILE 'D:/DA_DS_Internship/transformed_retail_sales.csv'
INTO TABLE retail_sales_data
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    Order_ID,
    @Order_Date,
    Customer_ID,
    Product_ID,
    Product_Name,
    Category,
    Region,
    Quantity,
    Sales,
    Profit,
    Year,
    Month,
    Month_Name,
    Quarter,
    Profit_Margin,
    Order_Value,
    Customer_Segment,
    Sales_Category,
    Profit_Category,
    Customer_Type,
    Product_Performance,
    Order_Size
)
SET Order_Date = STR_TO_DATE(@Order_Date, '%d-%m-%Y');
#Step 7 — Verify the import
SELECT COUNT(*) AS total_rows FROM retail_sales_data;
#Step 8 — now cheking few records
SELECT * FROM retail_sales_data LIMIT 5;
#Step 9 — Verify all records
SELECT COUNT(*) AS total_rows FROM retail_sales_data;

#Now Actual SQL Analysis Started

#Q1 : Total sales 
SELECT SUM(Sales) AS total_sales FROM retail_sales_data;
#Q2 : Total Profit
SELECT SUM(Profit) AS total_profit FROM retail_sales_data;
#Q3 : Total orders
SELECT COUNT(Order_ID) AS total_orders FROM retail_sales_data;
#Q4 : Total customers  
SELECT COUNT(DISTINCT Customer_ID) AS total_customers FROM retail_sales_data;
#Q5 : Average order value
SELECT ROUND(AVG(Order_Value), 2) AS average_order_value 
FROM retail_sales_data;
#Q6 : Sales by category  
SELECT Category, ROUND(SUM(Sales), 2) AS total_sales
FROM retail_sales_data
GROUP BY Category ORDER BY total_sales DESC;
#Q7 : Sales by region  
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_sales
FROM retail_sales_data
GROUP BY Region;
#Q8 : Profit by category 
SELECT Category, SUM(Profit) AS total_profit 
FROM retail_sales_data
GROUP BY Category
ORDER BY total_profit DESC;
#Q9 : Profit by region 
SELECT Region, SUM(Profit) AS total_profit
FROM retail_sales_data
GROUP BY Region
ORDER BY total_profit DESC;
#Q10 :  Sales by month  
SELECT Year, Month, Month_Name, SUM(Sales) AS total_sales
FROM retail_sales_data
GROUP BY Year, Month, Month_Name
ORDER BY Year, Month;
#Q11 :  Top 10 customers by sales
SELECT
    Customer_ID,
    SUM(Sales) AS total_sales
FROM retail_sales_data
GROUP BY Customer_ID
ORDER BY total_sales DESC
LIMIT 10;
#Q12 : Repeat customers  
SELECT Customer_ID, COUNT(Order_ID) AS total_orders
FROM retail_sales_data
WHERE Customer_ID IS NOT NULL
GROUP BY Customer_ID
HAVING COUNT(Order_ID) > 1
ORDER BY total_orders DESC;
#Q13 :  Average customer spending  
SELECT
    Customer_ID,
    ROUND(SUM(Sales), 2) AS customer_spending
FROM retail_sales_data
WHERE Customer_ID IS NOT NULL
GROUP BY Customer_ID
ORDER BY customer_spending DESC;
#calculate the average spending across all unique customers
SELECT ROUND(AVG(customer_spending), 2) AS average_customer_spending
FROM (SELECT SUM(Sales) AS customer_spending FROM retail_sales_data
    WHERE Customer_ID IS NOT NULL
    GROUP BY Customer_ID
) AS customer_totals;
#Q14 :  Top products by sales
SELECT
    Product_Name,
    ROUND(SUM(Sales), 2) AS total_sales
FROM retail_sales_data
GROUP BY Product_Name
ORDER BY total_sales DESC
LIMIT 10;
#Q15 : Bottom products  by sales
SELECT
    Product_Name,
    ROUND(SUM(Sales), 2) AS total_sales
FROM retail_sales_data
GROUP BY Product_Name
ORDER BY total_sales ASC
LIMIT 10;
#Q16 :  Most profitable products 
SELECT
    Product_Name,
    ROUND(SUM(Profit), 2) AS total_profit
FROM retail_sales_data
GROUP BY Product_Name
ORDER BY total_profit DESC
LIMIT 10;
#Q17 :  Customer ranking 
SELECT Customer_ID, ROUND(SUM(Sales), 2) AS total_sales, DENSE_RANK() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS customer_rank
FROM retail_sales_data
WHERE Customer_ID IS NOT NULL
GROUP BY Customer_ID
ORDER BY customer_rank;
#Q18 : Product ranking 
SELECT Product_Name, ROUND(SUM(Sales), 2) AS total_sales,
    DENSE_RANK() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS product_rank
FROM retail_sales_data
GROUP BY Product_Name
ORDER BY product_rank;
#Q19 : Monthly Sales growth  
WITH monthly_sales AS (
    SELECT Year,Month,Month_Name,SUM(Sales) AS total_sales
    FROM retail_sales_data
    GROUP BY Year, Month, Month_Name),
sales_comparison AS (
    SELECT Year,Month,Month_Name,total_sales,LAG(total_sales) OVER (
            ORDER BY Year, Month ) AS previous_month_sales FROM monthly_sales)
SELECT Year, Month_Name,ROUND(total_sales, 2) AS total_sales,ROUND(previous_month_sales, 2) AS previous_month_sales,
    ROUND((total_sales - previous_month_sales)/ NULLIF(previous_month_sales, 0) * 100,2) AS growth_percentage FROM sales_comparison 
    ORDER BY Year, Month;
    #Q20 :  Category ranking  
    SELECT Category,ROUND(SUM(Sales), 2) AS total_sales,
    DENSE_RANK() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS category_rank
FROM retail_sales_data
GROUP BY Category;


SELECT
    COUNT(*) AS total_rows,
    SUM(Sales) AS total_sales
FROM retail_sales_data;


SELECT
    Category,
    COUNT(*) AS total_rows,
    SUM(Sales) AS total_sales
FROM retail_analysis.retail_sales_data
GROUP BY Category WITH ROLLUP;


SELECT
    Category,
    SUM(Sales) AS total_sales
FROM retail_analysis.retail_sales_data
GROUP BY Category
ORDER BY total_sales DESC;

#Next check: Are there sales rows with a missing category?
SELECT
    COUNT(*) AS rows_with_missing_category,
    SUM(Sales) AS sales_with_missing_category
FROM retail_analysis.retail_sales_data
WHERE Category IS NULL;

#The overall total is 20,354,333, but the five category totals add up to 2,035,433. Let's check whether any individual sales values are unusually large.
SELECT
    Order_ID,
    Product_Name,
    Category,
    Sales
FROM retail_analysis.retail_sales_data
ORDER BY Sales DESC
LIMIT 10;

#check the totals directly in one query
SELECT
    SUM(Sales) AS overall_sales,
    SUM(CASE WHEN Category = 'Electronics' THEN Sales ELSE 0 END) AS electronics_sales,
    SUM(CASE WHEN Category = 'Furniture' THEN Sales ELSE 0 END) AS furniture_sales,
    SUM(CASE WHEN Category = 'Sports' THEN Sales ELSE 0 END) AS sports_sales,
    SUM(CASE WHEN Category = 'Beauty' THEN Sales ELSE 0 END) AS beauty_sales,
    SUM(CASE WHEN Category = 'Clothing' THEN Sales ELSE 0 END) AS clothing_sales
FROM retail_analysis.retail_sales_data
LIMIT 10;


