SELECT

COUNT(*) AS Total_Customers,

SUM(ChurnFlag) AS Churned_Customers,

SUM(
    CASE WHEN ChurnFlag = 0 THEN 1 ELSE 0 END
) AS Retained_Customers,

ROUND(
    AVG(ChurnFlag) * 100,
    2
) AS Churn_Rate,

ROUND(
    AVG(MonthlyCharges),
    2
) AS Average_Monthly_Charges,

ROUND(
    AVG(tenure),
    2
) AS Average_Tenure
FROM customer_churn;


SELECT

Contract,

COUNT(*) AS Total_Customers,

SUM(ChurnFlag) AS Churned_Customers,

ROUND(
    AVG(ChurnFlag) * 100,
    2
) AS Churn_Rate
FROM customer_churn

GROUP BY Contract

ORDER BY Churn_Rate DESC;


SELECT

PaymentMethod,

COUNT(*) AS Total_Customers,

SUM(ChurnFlag) AS Churned_Customers,

ROUND(
    AVG(ChurnFlag) * 100,
    2
) AS Churn_Rate
FROM customer_churn

GROUP BY PaymentMethod

ORDER BY Churn_Rate DESC;

SELECT

TenureGroup,

COUNT(*) AS Total_Customers,

SUM(ChurnFlag) AS Churned_Customers,

ROUND(
    AVG(ChurnFlag) * 100,
    2
) AS Churn_Rate
FROM customer_churn

GROUP BY TenureGroup

ORDER BY
CASE TenureGroup
WHEN '0-12 Months' THEN 1
WHEN '13-24 Months' THEN 2
WHEN '25-48 Months' THEN 3
WHEN '49-60 Months' THEN 4
WHEN '61-72 Months' THEN 5
END;

SELECT

InternetService,

COUNT(*) AS Total_Customers,

SUM(ChurnFlag) AS Churned_Customers,

ROUND(
    AVG(ChurnFlag) * 100,
    2
) AS Churn_Rate
FROM customer_churn

GROUP BY InternetService

ORDER BY Churn_Rate DESC;


SELECT

MonthlyChargeSegment,

COUNT(*) AS Total_Customers,

ROUND(
    AVG(MonthlyCharges),
    2
) AS Average_Monthly_Charges,

SUM(ChurnFlag) AS Churned_Customers,

ROUND(
    AVG(ChurnFlag) * 100,
    2
) AS Churn_Rate
FROM customer_churn

GROUP BY MonthlyChargeSegment

ORDER BY
CASE MonthlyChargeSegment
WHEN 'Low' THEN 1
WHEN 'Medium-Low' THEN 2
WHEN 'Medium-High' THEN 3
WHEN 'High' THEN 4
END;


SELECT

TotalServices,

COUNT(*) AS Total_Customers,

SUM(ChurnFlag) AS Churned_Customers,

ROUND(
    AVG(ChurnFlag) * 100,
    2
) AS Churn_Rate
FROM customer_churn

GROUP BY TotalServices

ORDER BY TotalServices;


SELECT
    'OnlineSecurity' AS Service,
    OnlineSecurity AS Status,
    COUNT(*) AS Customers,
    SUM(ChurnFlag) AS Churned,
    ROUND(AVG(ChurnFlag) * 100, 2) AS Churn_Rate
FROM customer_churn
GROUP BY OnlineSecurity

UNION ALL

SELECT
    'OnlineBackup',
    OnlineBackup,
    COUNT(*),
    SUM(ChurnFlag),
    ROUND(AVG(ChurnFlag) * 100, 2)
FROM customer_churn
GROUP BY OnlineBackup

UNION ALL

SELECT
    'DeviceProtection',
    DeviceProtection,
    COUNT(*),
    SUM(ChurnFlag),
    ROUND(AVG(ChurnFlag) * 100, 2)
FROM customer_churn
GROUP BY DeviceProtection

UNION ALL

SELECT
    'TechSupport',
    TechSupport,
    COUNT(*),
    SUM(ChurnFlag),
    ROUND(AVG(ChurnFlag) * 100, 2)
FROM customer_churn
GROUP BY TechSupport

UNION ALL

SELECT
    'StreamingTV',
    StreamingTV,
    COUNT(*),
    SUM(ChurnFlag),
    ROUND(AVG(ChurnFlag) * 100, 2)
FROM customer_churn
GROUP BY StreamingTV

UNION ALL

SELECT
    'StreamingMovies',
    StreamingMovies,
    COUNT(*),
    SUM(ChurnFlag),
    ROUND(AVG(ChurnFlag) * 100, 2)
FROM customer_churn
GROUP BY StreamingMovies

ORDER BY Service, Status;



SELECT

SUM(MonthlyCharges) AS Churned_Monthly_Charges,

ROUND(
    AVG(MonthlyCharges),
    2
) AS Average_Churned_Monthly_Charge,

COUNT(*) AS Churned_Customers
FROM customer_churn

WHERE ChurnFlag = 1;