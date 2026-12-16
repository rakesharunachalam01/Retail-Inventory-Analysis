CREATE DATABASE retail_inventory;
USE retail_inventory;
show tables;
RENAME TABLE retail_inventory_cleaned TO inventory;

-- CHECK IMPORTED DATA
SELECT * FROM inventory;

-- TOTAL RECORDS
SELECT COUNT(*) AS Total_Records
FROM inventory;

-- COLUMN NAMES AND DATATYPES
DESC inventory;

-- CHECK MISSING VALUES
SELECT * FROM inventory
WHERE Product_ID IS NULL
OR Product_Name IS NULL
OR Category IS NULL
OR Stock_Quantity IS NULL
OR Unit_Cost IS NULL;

-- Check Duplicate Product IDs
SELECT Product_ID, COUNT(*) AS Total
FROM inventory
GROUP BY Product_ID
HAVING COUNT(*) > 1;

-- KPI ANALYSIS

-- TOTAL PRODUCTS
SELECT COUNT(DISTINCT Product_ID) AS Total_Products
FROM inventory;

-- Total Inventory Value
SELECT ROUND(SUM(Inventory_Value),2) AS Total_Inventory_Value
FROM inventory;

-- Total Stock Quantity
SELECT SUM(Stock_Quantity) AS Total_Stock_Quantity
FROM inventory;

-- Total Units Sold
SELECT SUM(Units_Sold) AS Total_Units_Sold
FROM inventory;

-- Low Stock Products
SELECT COUNT(*) AS Low_Stock_Products
FROM inventory
WHERE Stock_Status = 'Low Stock';

-- Slow-Moving Inventory Percentage
SELECT ROUND(
    SUM(CASE WHEN Movement_Status = 'Slow Moving'
    THEN Inventory_Value ELSE 0 END)
    / SUM(Inventory_Value) * 100, 2
) AS Slow_Moving_Percentage
FROM inventory;

-- Inventory Analysis

-- Category-wise Inventory Value
SELECT Category,
ROUND(SUM(Inventory_Value),2) AS Total_Value
FROM inventory
GROUP BY Category
ORDER BY Total_Value DESC;

-- Highest Inventory Value Category
SELECT Category,
SUM(Inventory_Value) AS Total_Value
FROM inventory
GROUP BY Category
ORDER BY Total_Value DESC
LIMIT 1;

-- Top 10 Selling Products
SELECT Product_Name,
SUM(Units_Sold) AS Total_Units_Sold
FROM inventory
GROUP BY Product_Name
ORDER BY Total_Units_Sold DESC
LIMIT 10;

-- Highest Selling Product
SELECT Product_Name,
SUM(Units_Sold) AS Total_Units_Sold
FROM inventory
GROUP BY Product_Name
ORDER BY Total_Units_Sold DESC
LIMIT 1;

-- Stock Status Analysis
SELECT Stock_Status,
COUNT(*) AS Product_Count
FROM inventory
GROUP BY Stock_Status;

-- Low Stock Product Details
SELECT Product_ID, Product_Name,
Stock_Quantity, Reorder_Level
FROM inventory
WHERE Stock_Status = 'Low Stock';

-- Product Movement Analysis
SELECT Movement_Status,
COUNT(*) AS Product_Count
FROM inventory
GROUP BY Movement_Status;

-- ABC Inventory Analysis
SELECT ABC_Category,
COUNT(*) AS Product_Count,
SUM(Inventory_Value) AS Total_Value
FROM inventory
GROUP BY ABC_Category
ORDER BY ABC_Category;

-- Store-wise Inventory Value
SELECT Store_Location,
SUM(Inventory_Value) AS Total_Value
FROM inventory
GROUP BY Store_Location
ORDER BY Total_Value DESC;

-- Highest Inventory Value Store
SELECT Store_Location,
SUM(Inventory_Value) AS Total_Value
FROM inventory
GROUP BY Store_Location
ORDER BY Total_Value DESC
LIMIT 1;

-- Slow-Moving Inventory Value
SELECT Movement_Status,
SUM(Inventory_Value) AS Total_Value
FROM inventory
WHERE Movement_Status = 'Slow Moving'
GROUP BY Movement_Status;

-- Units Sold Statistics
SELECT
ROUND(AVG(Units_Sold),2) AS Mean,
MIN(Units_Sold) AS Minimum,
MAX(Units_Sold) AS Maximum,
ROUND(STDDEV_POP(Units_Sold),2) AS Standard_Deviation
FROM inventory;

-- Inventory Value Statistics
SELECT
ROUND(AVG(Inventory_Value),2) AS Mean,
MIN(Inventory_Value) AS Minimum,
MAX(Inventory_Value) AS Maximum,
ROUND(STDDEV_POP(Inventory_Value),2) AS Standard_Deviation
FROM inventory;

