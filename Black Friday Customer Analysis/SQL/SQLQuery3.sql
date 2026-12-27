-- Step 1: Create a summary of each customer's purchasing behavior
WITH Customer_Summary AS (
    SELECT
        User_ID,
        Gender,
        Age,
        COUNT(*) AS Purchase_Record_Count, -- Number of purchases made by each customer
        SUM(Purchase) AS Customer_Total_Value, -- Total amount spent by each customer
        AVG(CAST(Purchase AS FLOAT)) AS Average_Purchase_Value -- Average amount spent per purchase
    FROM dbo.black_friday
    GROUP BY User_ID, Gender, Age
)

-- Step 2: Analyze purchasing behavior by gender and age group
SELECT
    Gender,
    Age,
    COUNT(*) AS Customer_Count, -- Number of customers in each group
    AVG(CAST(Purchase_Record_Count AS FLOAT)) AS Average_Purchase_Records, -- Average number of purchases per customer
    AVG(CAST(Customer_Total_Value AS FLOAT)) AS Average_Customer_Value, -- Average total spending per customer
    AVG(Average_Purchase_Value) AS Average_Purchase_Value -- Average purchase value per customer
FROM Customer_Summary
GROUP BY Gender, Age
ORDER BY Average_Customer_Value DESC; -- Rank groups by average customer spending, highest first