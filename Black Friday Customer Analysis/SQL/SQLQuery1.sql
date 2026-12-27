-- Analyze customer purchasing behavior by grouping records for each customer
SELECT
    User_ID,
    Gender,
    Age,
    Marital_Status,
    City_Category,
    COUNT(*) AS Purchase_Record_Count, -- Number of purchase records for each customer
    SUM(Purchase) AS Customer_Total_Value, -- Total amount spent by each customer
    AVG(CAST(Purchase AS FLOAT)) AS Average_Purchase_Value -- Average purchase value per record
FROM dbo.black_friday
GROUP BY
    User_ID,
    Gender,
    Age,
    Marital_Status,
    City_Category
ORDER BY Customer_Total_Value DESC; -- Show customers with the highest total spending first