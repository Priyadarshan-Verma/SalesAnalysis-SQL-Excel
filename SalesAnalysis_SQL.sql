CREATE DATABASE superstoredb;
USE superstoredb;

CREATE TABLE sales (
    ShipMode VARCHAR(50),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(100),
    State VARCHAR(100),
    PostalCode VARCHAR(20),
    Region VARCHAR(50),
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(10,2)
);
SELECT * FROM sales;
#TOTAL PROFIT AND SALES BY REGION:
SELECT Region, 
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Region
ORDER BY Total_Sales DESC;

#TOP 10 STATES BY PROFIT:
SELECT State, SUM(Profit) AS Total_Profit
FROM Sales 
GROUP BY State
ORDER BY Total_Profit DESC
LIMIT 10;

#TOTAL SALES AND PROFIT BY CATEGORY:
SELECT Category, 
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Category
ORDER BY Total_Sales DESC;

#TOP 10 DISCOUNTS GIVEN:
SELECT ShipMode, Segment, Category, SubCategory, Sales, Profit, Discount
FROM sales
ORDER BY Discount DESC
LIMIT 10;

#CITY WITH MOST SALES:
SELECT City, SUM(Sales) AS Total_Sales
FROM sales
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 1;














