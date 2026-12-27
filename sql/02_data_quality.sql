SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT customerID) AS Unique_Customers
FROM customer_churn;


SELECT
customerID,
COUNT() AS Duplicate_Count
FROM customer_churn
GROUP BY customerID
HAVING COUNT() > 1;


SELECT
SUM(CASE WHEN customerID IS NULL THEN 1 ELSE 0 END)
AS Missing_CustomerID,

SUM(CASE WHEN tenure IS NULL THEN 1 ELSE 0 END)
    AS Missing_Tenure,

SUM(CASE WHEN MonthlyCharges IS NULL THEN 1 ELSE 0 END)
    AS Missing_MonthlyCharges,

SUM(CASE WHEN TotalCharges IS NULL THEN 1 ELSE 0 END)
    AS Missing_TotalCharges,

SUM(CASE WHEN Churn IS NULL THEN 1 ELSE 0 END)
    AS Missing_Churn
FROM customer_churn;

SELECT *
FROM customer_churn
WHERE
    tenure < 0
    OR tenure > 72
    OR MonthlyCharges < 0
    OR TotalCharges < 0
    OR SeniorCitizen NOT IN (0, 1)
    OR TotalServices NOT BETWEEN 1 AND 8;

    SELECT *
FROM customer_churn
WHERE
    (Churn = 'Yes' AND ChurnFlag != 1)
    OR
    (Churn = 'No' AND ChurnFlag != 0);

    SELECT
Churn,
COUNT(*) AS Customers,

ROUND(
    COUNT(*) * 100.0 /
    (SELECT COUNT(*) FROM customer_churn),
    2
) AS Percentage
FROM customer_churn
GROUP BY Churn;