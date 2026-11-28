CREATE DATABASE IF NOT EXISTS customer_segmentation_db;
USE customer_segmentation_db;

SELECT COUNT(*) AS Total_Customers
FROM customer_segmentation;

SELECT *
FROM customer_segmentation
LIMIT 10;

DESCRIBE customer_segmentation;

SELECT
    `Customer ID`,
    Recency,
    Frequency,
    Monetary,
    Customer_Segment
FROM customer_segmentation
ORDER BY Monetary DESC
LIMIT 10;

-- 5. Frequency analysis
SELECT
    Frequency,
    COUNT(*) AS Customer_Count
FROM customer_segmentation
GROUP BY Frequency
ORDER BY Frequency DESC;

SELECT
    Customer_Segment,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Recency), 2) AS Avg_Recency,
    ROUND(AVG(Frequency), 2) AS Avg_Frequency,
    ROUND(AVG(Monetary), 2) AS Avg_Monetary
FROM customer_segmentation
GROUP BY Customer_Segment
ORDER BY Total_Customers DESC;

SELECT
    Customer_Segment,
    ROUND(SUM(Monetary), 2) AS Total_Revenue
FROM customer_segmentation
GROUP BY Customer_Segment
ORDER BY Total_Revenue DESC;


SELECT
    ROUND(AVG(Recency), 2) AS Average_Recency,
    ROUND(AVG(Frequency), 2) AS Average_Frequency,
    ROUND(AVG(Monetary), 2) AS Average_Monetary
FROM customer_segmentation;

SELECT
    Customer_Segment,
    COUNT(*) AS Customer_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_segmentation),
        2
    ) AS Percentage
FROM customer_segmentation
GROUP BY Customer_Segment
ORDER BY Customer_Count DESC;

SELECT
    Cluster,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Recency), 2) AS Avg_Recency,
    ROUND(AVG(Frequency), 2) AS Avg_Frequency,
    ROUND(AVG(Monetary), 2) AS Avg_Monetary
FROM customer_segmentation
GROUP BY Cluster
ORDER BY Cluster;
