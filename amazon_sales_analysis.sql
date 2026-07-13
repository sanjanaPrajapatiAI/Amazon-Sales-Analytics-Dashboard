CREATE DATABASE amazon_sales_analysis;
USE amazon_sales_analysis;
SELECT VERSION();
SHOW TABLES;
SELECT COUNT(*) FROM amazon;
DROP TABLE IF EXISTS amazon;
CREATE TABLE amazon (
    OrderID VARCHAR(20),
    OrderDate DATE,
    CustomerID VARCHAR(20),
    CustomerName VARCHAR(100),
    ProductID VARCHAR(20),
    ProductName VARCHAR(150),
    Category VARCHAR(100),
    Brand VARCHAR(100),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    Discount DECIMAL(5,2),
    Tax DECIMAL(10,2),
    ShippingCost DECIMAL(10,2),
    TotalAmount DECIMAL(12,2),
    PaymentMethod VARCHAR(50),
    OrderStatus VARCHAR(50),
    City VARCHAR(100),
    State VARCHAR(50),
    Country VARCHAR(100),
    SellerID VARCHAR(20)
);

SHOW TABLES;
DESCRIBE amazon;
SELECT COUNT(*) AS Total_Rows
FROM amazon;
SELECT *
FROM amazon
LIMIT 10;
DESCRIBE amazon;

-- Total Unique Customers

SELECT COUNT(DISTINCT CustomerID) AS Total_Customers
FROM amazon;

-- total product

SELECT COUNT(DISTINCT ProductID) AS Total_Products
FROM amazon;

-- Date Range

SELECT
MIN(OrderDate) AS Start_Date,
MAX(OrderDate) AS End_Date
FROM amazon;

-- Missing Values

SELECT
SUM(OrderID IS NULL) AS OrderID,
SUM(CustomerID IS NULL) AS CustomerID,
SUM(ProductID IS NULL) AS ProductID,
SUM(ProductName IS NULL) AS ProductName,
SUM(Category IS NULL) AS Category,
SUM(Quantity IS NULL) AS Quantity,
SUM(UnitPrice IS NULL) AS UnitPrice
FROM amazon;

-- Duplicate Orders

SELECT
OrderID,
COUNT(*)
FROM amazon
GROUP BY OrderID
HAVING COUNT(*)>1;

-- Invalid Quantity

SELECT *
FROM amazon
WHERE Quantity<=0;

-- Invalid Price

SELECT *
FROM amazon
WHERE UnitPrice<=0;


-- What is the total sales generated?
SELECT
ROUND(SUM(TotalAmount),2) AS Total_Sales
FROM amazon;

-- Total Orders
SELECT
COUNT(*) AS Total_Orders
FROM amazon;

-- Average Order Value (AOV)

SELECT
ROUND(AVG(TotalAmount),2) AS Average_Order_Value
FROM amazon;

-- Top 10 Best Selling Products
SELECT
ProductName,
SUM(Quantity) AS Total_Quantity_Sold
FROM amazon
GROUP BY ProductName
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;

-- Top 10 Revenue Generating Products

SELECT
ProductName,
ROUND(SUM(TotalAmount),2) AS Revenue
FROM amazon
GROUP BY ProductName
ORDER BY Revenue DESC
LIMIT 10;

-- Category-wise Sales
SELECT
Category,
ROUND(SUM(TotalAmount),2) AS Revenue
FROM amazon
GROUP BY Category
ORDER BY Revenue DESC;

-- Brand-wise Sales
SELECT
Brand,
ROUND(SUM(TotalAmount),2) AS Revenue
FROM amazon
GROUP BY Brand
ORDER BY Revenue DESC;

-- Top 10 Customers by Spending
SELECT
CustomerName,
ROUND(SUM(TotalAmount),2) AS Total_Spent
FROM amazon
GROUP BY CustomerName
ORDER BY Total_Spent DESC
LIMIT 10;

-- Most Used Payment Method
SELECT
PaymentMethod,
COUNT(*) AS Orders
FROM amazon
GROUP BY PaymentMethod
ORDER BY Orders DESC;

-- Order Status Analysis
SELECT
OrderStatus,
COUNT(*) AS Orders
FROM amazon
GROUP BY OrderStatus
ORDER BY Orders DESC;


-- 11 to 20 question 

-- 1) Management wants to identify the Top 10 states generating the highest revenue.

select state,
round(sum(TotalAmount),2) as total_revenue
from amazon
group by state
order by total_revenue desc
limit 10;

-- 2)Find the Top 10 cities generating the highest revenue.
select city,
round(sum(TotalAmount),2) as total_revenue
from amazon
group by city
order by total_revenue desc
limit 10; 
describe amazon;

-- 3)Which product category generated the highest revenue?
SELECT
    Category,
    ROUND(SUM(TotalAmount),2) AS Total_Revenue
FROM amazon
GROUP BY Category
ORDER BY Total_Revenue DESC;

-- 4) Which brand generated the highest revenue?
describe amazon;
select brand,
round(sum(TotalAmount),2) as total_revenue
from amazon
group by brand
order by total_revenue desc;

-- 5) Find the Top 10 customers who spent the most money.
select CustomerName,
round(sum(TotalAmount),2) as total_price
from amazon
group by CustomerName
order by total_price desc
limit 10;

-- 6) Which payment method is used the most?

SELECT
    PaymentMethod,
    COUNT(*) AS Total_Orders
FROM amazon
GROUP BY PaymentMethod
ORDER BY Total_Orders DESC
LIMIT 1;

-- 7) Which order status has the highest number of orders?
describe amazon;
select OrderStatus,
count(*) as total_order
from amazon
group by OrderStatus
order by total_order desc;

-- 8) Find the Top 5 products sold based on quantity.
SELECT
    ProductName,
    SUM(Quantity) AS Total_Quantity_Sold
FROM amazon
GROUP BY ProductName
ORDER BY Total_Quantity_Sold DESC
LIMIT 5;


-- 9) Which category sold the highest quantity of products?

select Category,
sum(Quantity) as total_quantity 
from amazon
group by category 
order by total_quantity desc;

-- 10) Find the average discount given in each category.
select Category,
round(avg(Discount)) as total_discount
from amazon
group by Category
order by total_discount desc;

-- Level 3 
-- 1) Show monthly revenue.
describe amazon;

SELECT
    MONTH(OrderDate) AS Month_Number,
    ROUND(SUM(TotalAmount),2) AS Total_Revenue
FROM amazon
GROUP BY MONTH(OrderDate)
ORDER BY MONTH(OrderDate);

-- 2) Customers who placed more than 5 orders.
SELECT
    CustomerName,
    COUNT(*) AS Total_Orders
FROM amazon
GROUP BY CustomerName
HAVING COUNT(*) > 5
ORDER BY Total_Orders DESC;

-- 3) Year-wise revenue.
select year(OrderDate) as order_year,
round(sum(TotalAmount),2) as total_revenue
from amazon
group by year(OrderDate)
order by year(OrderDate);

-- 4) Revenue by payment method. 
describe amazon;
select PaymentMethod,
round(sum(TotalAmount),2) as total_revenue 
from amazon 
group by PaymentMethod
order by total_revenue desc;
 
 -- 5)Customers who placed more than 5 orders.
 describe amazon;
 select CustomerName,
 count(*) as total_order
 from amazon
 
 group by CustomerName
having count(*)>5
 order by total_order desc;
 
 
 
 -- 6)Categories having revenue greater than ₹1,000,000.
 select Category,
 round(sum(TotalAmount),2) as total_revenue 
 from amazon 
 group by Category 
 HAVING SUM(TotalAmount) > 100000
 order by total_revenue desc;
 

 
 -- 8) Weekend vs Weekday sales.
 SELECT
    CASE
        WHEN DAYNAME(OrderDate) IN ('Saturday', 'Sunday')
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS Day_Type,

    ROUND(SUM(TotalAmount),2) AS Total_Revenue

FROM amazon

GROUP BY Day_Type

ORDER BY Total_Revenue DESC;
 
 -- 9) Monthly average order value.
 
SELECT
    MONTH(OrderDate) AS Month_Number,
    ROUND(AVG(TotalAmount),2) AS Average_Order_Value
FROM amazon
GROUP BY MONTH(OrderDate)
ORDER BY Month_Number;
 
 
 -- 10) Top category every month.
 
SELECT
    MONTHNAME(OrderDate) AS Month_Name,
    Category,
    ROUND(SUM(TotalAmount),2) AS Total_Revenue
FROM amazon
GROUP BY MONTH(OrderDate), MONTHNAME(OrderDate), Category
ORDER BY MONTH(OrderDate), Total_Revenue DESC;


SELECT USER(), CURRENT_USER();

SELECT Host, User
FROM mysql.user;

SHOW VARIABLES LIKE 'default_authentication_plugin';

SELECT user, host, plugin
FROM mysql.user
WHERE user='root';

ALTER USER 'root'@'localhost'
IDENTIFIED WITH mysql_native_password
BY 'sanju7470';

FLUSH PRIVILEGES;

SELECT user, host, plugin
FROM mysql.user
WHERE user='root';









