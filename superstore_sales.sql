create database superstore;
use superstore;
SELECT *
FROM superstore_sales
LIMIT 10;
SHOW COLUMNS FROM superstore_sales;
UPDATE superstore_sales
SET order_date_new =
STR_TO_DATE(`Order Date`, '%m/%d/%Y');
ALTER TABLE superstore_sales
ADD COLUMN ship_date_new DATE;
UPDATE superstore_sales
SET ship_date_new =
STR_TO_DATE(`Ship Date`, '%m/%d/%Y');
DESCRIBE superstore_sales;
UPDATE superstore_sales
SET order_date_new =
STR_TO_DATE(`Order Date`, '%m/%d/%Y');
SELECT
`Order Date`,
order_date_new
FROM superstore_sales
LIMIT 10;
UPDATE superstore_sales
SET ship_date_new =
STR_TO_DATE(`Ship Date`, '%m/%d/%Y');
SELECT
`Ship Date`,
ship_date_new
FROM superstore_sales
LIMIT 10;
SELECT
MIN(order_date_new) AS first_order,
MAX(order_date_new) AS last_order
FROM superstore_sales;

#total sales
SELECT                                  
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_sales;

#Total Profit
SELECT
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales;

#Total Orders
SELECT
COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore_sales;

#Monthly Sales Trend
SELECT
YEAR(order_date_new) AS Year,
MONTH(order_date_new) AS Month,
ROUND(SUM(Sales),2) AS Monthly_Sales
FROM superstore_sales
GROUP BY Year, Month
ORDER BY Year, Month;	

#Monthly Profit Trend
SELECT
YEAR(order_date_new) AS Year,
MONTH(order_date_new) AS Month,
ROUND(SUM(Profit),2) AS Monthly_Profit
FROM superstore_sales
GROUP BY Year, Month
ORDER BY Year, Month;

#Region Analysis
SELECT
Region,
ROUND(SUM(Sales),2) AS Sales,
ROUND(SUM(Profit),2) AS Profit
FROM superstore_sales
GROUP BY Region
ORDER BY Sales DESC;

#Category analysis
SELECT
Category,
ROUND(SUM(Sales),2) AS Sales,
ROUND(SUM(Profit),2) AS Profit
FROM superstore_sales
GROUP BY Category
ORDER BY Sales DESC;

#Sub-Category Analysis
SELECT
`Sub-Category`,
ROUND(SUM(Sales),2) AS Sales,
ROUND(SUM(Profit),2) AS Profit
FROM superstore_sales
GROUP BY `Sub-Category`
ORDER BY Sales DESC;

#Top 10 Products
SELECT
`Product Name`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_sales
GROUP BY `Product Name`
ORDER BY Sales DESC
LIMIT 10;

#Worst Products (Loss Making)
SELECT
`Product Name`,
ROUND(SUM(Profit),2) AS Profit
FROM superstore_sales
GROUP BY `Product Name`
ORDER BY Profit ASC
LIMIT 10;

#Top Customers
SELECT
`Customer Name`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_sales
GROUP BY `Customer Name`
ORDER BY Sales DESC
LIMIT 10;

ALTER TABLE superstore_sales
RENAME COLUMN `Order ID` TO order_id;
ALTER TABLE superstore_sales
RENAME COLUMN `Customer Name` TO customer_name;
ALTER TABLE superstore_sales
RENAME COLUMN `Product Name` TO product_name;
ALTER TABLE superstore_sales
RENAME COLUMN `Sub-Category` TO sub_category;
ALTER TABLE superstore_sales
RENAME COLUMN `Ship Date` TO ship_date;