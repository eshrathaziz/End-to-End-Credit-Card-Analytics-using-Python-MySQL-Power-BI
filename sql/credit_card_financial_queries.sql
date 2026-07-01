-- ============================================
-- Credit Card Financial Analytics
-- Author: Eshrath Aziz
-- ============================================

CREATE DATABASE IF NOT EXISTS credit_card_financial_analytics;

USE credit_card_financial_analytics;

-- ============================================
-- BASIC SQL QUERIES
-- ============================================

-- Query 1: Total Customers

SELECT COUNT(*) AS Total_Customers
FROM credit_card_financial;

-- Query 2: Total Revenue

SELECT SUM(Total_Trans_Amt) AS Total_Revenue
FROM credit_card_financial;

-- Query 3: Average Transaction Amount

SELECT ROUND(AVG(Total_Trans_Amt),2) AS Average_Transaction
FROM credit_card_financial;

-- Query 4: Average Credit Limit

SELECT ROUND(AVG(Credit_Limit),2) AS Average_Credit_Limit
FROM credit_card_financial;

-- Query 5: Revenue by Card Category

SELECT
    Card_Category,
    SUM(Total_Trans_Amt) AS Revenue
FROM credit_card_financial
GROUP BY Card_Category
ORDER BY Revenue DESC;


-- Query 2: Total Revenue

SELECT
    SUM(Total_Trans_Amt) AS Total_Revenue
FROM credit_card_financial;

-- Query 3: Average Transaction Amount

SELECT
    ROUND(AVG(Total_Trans_Amt),2) AS Average_Transaction
FROM credit_card_financial;


-- Query 4: Highest Transaction Amount

SELECT
    MAX(Total_Trans_Amt) AS Highest_Transaction
FROM credit_card_financial;

-- Query 5: Lowest Transaction Amount

SELECT
    MIN(Total_Trans_Amt) AS Lowest_Transaction
FROM credit_card_financial;

-- Query 6: Average Credit Limit

SELECT
    ROUND(AVG(Credit_Limit),2) AS Average_Credit_Limit
FROM credit_card_financial;

-- Query 7: Revenue by Card Category

SELECT
    Card_Category,
    SUM(Total_Trans_Amt) AS Revenue
FROM credit_card_financial
GROUP BY Card_Category
ORDER BY Revenue DESC;

-- Query 8: Revenue by Gender

SELECT
    Gender,
    SUM(Total_Trans_Amt) AS Revenue
FROM credit_card_financial
GROUP BY Gender
ORDER BY Revenue DESC;

-- Query 9: Revenue by Age Group

SELECT
    Age_Group,
    SUM(Total_Trans_Amt) AS Revenue
FROM credit_card_financial
GROUP BY Age_Group
ORDER BY Revenue DESC;

-- Query 10: Top 10 States by Revenue

SELECT
    state_cd,
    SUM(Total_Trans_Amt) AS Revenue
FROM credit_card_financial
GROUP BY state_cd
ORDER BY Revenue DESC
LIMIT 10;

-- Query 11: Revenue by Customer Job

SELECT
    Customer_Job,
    SUM(Total_Trans_Amt) AS Revenue
FROM credit_card_financial
GROUP BY Customer_Job
ORDER BY Revenue DESC;

-- Query 12: Customers with Credit Limit above 30,000

SELECT Client_Num, Credit_Limit
FROM credit_card_financial
WHERE Credit_Limit > 30000
ORDER BY Credit_Limit DESC;

-- Query 13: Customers with Personal Loan

SELECT COUNT(*) AS Customers_With_Personal_Loan
FROM credit_card_financial
WHERE Personal_loan = 'yes';

-- Query 14: Customers Owning a Car

SELECT COUNT(*) AS Car_Owners
FROM credit_card_financial
WHERE Car_Owner = 'yes';

-- Query 15: Revenue by Marital Status

SELECT
    Marital_Status,
    SUM(Total_Trans_Amt) AS Revenue
FROM credit_card_financial
GROUP BY Marital_Status
ORDER BY Revenue DESC;

-- Query 16: Revenue by Education Level

SELECT
    Education_Level,
    SUM(Total_Trans_Amt) AS Revenue
FROM credit_card_financial
GROUP BY Education_Level
ORDER BY Revenue DESC;

-- Query 17: Average Income by Customer Job

SELECT
    Customer_Job,
    ROUND(AVG(Income),2) AS Average_Income
FROM credit_card_financial
GROUP BY Customer_Job
ORDER BY Average_Income DESC;

-- Query 18: Top 10 Highest Spending Customers

SELECT
    Client_Num,
    Total_Trans_Amt
FROM credit_card_financial
ORDER BY Total_Trans_Amt DESC
LIMIT 10;

-- Query 19: Average Customer Satisfaction by Card Category

SELECT
    Card_Category,
    ROUND(AVG(Cust_Satisfaction_Score),2) AS Avg_Satisfaction
FROM credit_card_financial
GROUP BY Card_Category
ORDER BY Avg_Satisfaction DESC;

-- Query 20: Revenue by Chip Usage

SELECT
    Use_Chip,
    SUM(Total_Trans_Amt) AS Revenue
FROM credit_card_financial
GROUP BY Use_Chip
ORDER BY Revenue DESC;

-- Query 21: Customer Spending Category

SELECT
    Client_Num,
    Total_Trans_Amt,
    CASE
        WHEN Total_Trans_Amt >= 8000 THEN 'High Spender'
        WHEN Total_Trans_Amt >= 4000 THEN 'Medium Spender'
        ELSE 'Low Spender'
    END AS Spending_Category
FROM credit_card_financial;

-- Query 22: Spending Category Distribution

SELECT
    CASE
        WHEN Total_Trans_Amt >= 8000 THEN 'High Spender'
        WHEN Total_Trans_Amt >= 4000 THEN 'Medium Spender'
        ELSE 'Low Spender'
    END AS Spending_Category,
    COUNT(*) AS Customers
FROM credit_card_financial
GROUP BY Spending_Category;

-- Query 23: High Revenue States

SELECT
    state_cd,
    SUM(Total_Trans_Amt) AS Revenue
FROM credit_card_financial
GROUP BY state_cd
HAVING Revenue > 2000000
ORDER BY Revenue DESC;

-- Query 24: Card Category Performance

SELECT
    Card_Category,
    ROUND(AVG(Total_Trans_Amt),2) AS Avg_Transaction
FROM credit_card_financial
GROUP BY Card_Category
ORDER BY Avg_Transaction DESC
LIMIT 5;

-- Query 25: Customer Ranking

SELECT
    Client_Num,
    Total_Trans_Amt,
    RANK() OVER (ORDER BY Total_Trans_Amt DESC) AS Customer_Rank
FROM credit_card_financial;

-- Query 26: Credit Limit Ranking

SELECT
    Client_Num,
    Credit_Limit,
    DENSE_RANK() OVER (ORDER BY Credit_Limit DESC) AS Credit_Rank
FROM credit_card_financial;

-- Query 27: Running Revenue Total

SELECT
    Client_Num,
    Total_Trans_Amt,
    SUM(Total_Trans_Amt) OVER (ORDER BY Client_Num) AS Running_Revenue
FROM credit_card_financial;

-- Query 28: Above Average Transactions

SELECT
    Client_Num,
    Total_Trans_Amt
FROM credit_card_financial
WHERE Total_Trans_Amt >
(
    SELECT AVG(Total_Trans_Amt)
    FROM credit_card_financial
);

-- Query 29: Highest Transaction by Card Category

SELECT *
FROM
(
    SELECT
        Client_Num,
        Card_Category,
        Total_Trans_Amt,
        RANK() OVER(
            PARTITION BY Card_Category
            ORDER BY Total_Trans_Amt DESC
        ) AS rnk
    FROM credit_card_financial
) ranked
WHERE rnk = 1;

-- Query 30: Income Segmentation

SELECT
    CASE
        WHEN Income >= 100000 THEN 'High Income'
        WHEN Income >= 50000 THEN 'Middle Income'
        ELSE 'Low Income'
    END AS Income_Group,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Total_Trans_Amt),2) AS Avg_Transaction
FROM credit_card_financial
GROUP BY Income_Group;

