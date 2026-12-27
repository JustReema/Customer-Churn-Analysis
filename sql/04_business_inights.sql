WITH CustomerSegments AS (

SELECT

    Contract,
    PaymentMethod,

    COUNT(*) AS Total_Customers,

    SUM(ChurnFlag) AS Churned_Customers,

    AVG(ChurnFlag) * 100 AS Churn_Rate

FROM customer_churn

GROUP BY
    Contract,
    PaymentMethod
)

SELECT

Contract,
PaymentMethod,
Total_Customers,
Churned_Customers,

ROUND(Churn_Rate, 2) AS Churn_Rate
FROM CustomerSegments

WHERE Total_Customers >= 30

ORDER BY Churn_Rate DESC;

WITH ContractMetrics AS (

SELECT

    Contract,

    COUNT(*) AS Total_Customers,

    AVG(ChurnFlag) * 100 AS Churn_Rate

FROM customer_churn

GROUP BY Contract
)

SELECT

Contract,
Total_Customers,

ROUND(Churn_Rate, 2) AS Churn_Rate,

RANK() OVER (
    ORDER BY Churn_Rate DESC
) AS Churn_Rank
FROM ContractMetrics;

WITH SegmentMetrics AS (

SELECT

    Contract,
    TenureGroup,
    MonthlyChargeSegment,

    COUNT(*) AS Total_Customers,

    SUM(ChurnFlag) AS Churned_Customers,

    AVG(ChurnFlag) * 100 AS Churn_Rate

FROM customer_churn

GROUP BY
    Contract,
    TenureGroup,
    MonthlyChargeSegment

HAVING COUNT(*) >= 30
),

RankedSegments AS (

SELECT

    *,

    ROW_NUMBER() OVER (
        ORDER BY Churn_Rate DESC
    ) AS Segment_Rank

FROM SegmentMetrics
)

SELECT

Contract,
TenureGroup,
MonthlyChargeSegment,

Total_Customers,
Churned_Customers,

ROUND(Churn_Rate, 2) AS Churn_Rate,

Segment_Rank
FROM RankedSegments

WHERE Segment_Rank <= 20

ORDER BY Segment_Rank;
WITH TenureMetrics AS (

SELECT

    TenureGroup,

    COUNT(*) AS Total_Customers,

    AVG(ChurnFlag) * 100 AS Churn_Rate,

    CASE TenureGroup
        WHEN '0-12 Months' THEN 1
        WHEN '13-24 Months' THEN 2
        WHEN '25-48 Months' THEN 3
        WHEN '49-60 Months' THEN 4
        WHEN '61-72 Months' THEN 5
    END AS Sort_Order

FROM customer_churn

GROUP BY TenureGroup
),

PreviousMetrics AS (

SELECT

    *,

    LAG(Churn_Rate) OVER (
        ORDER BY Sort_Order
    ) AS Previous_Churn_Rate

FROM TenureMetrics
)

SELECT

TenureGroup,
Total_Customers,

ROUND(Churn_Rate, 2) AS Churn_Rate,

ROUND(Previous_Churn_Rate, 2)
    AS Previous_Churn_Rate,

ROUND(
    Churn_Rate - Previous_Churn_Rate,
    2
) AS Rate_Change
FROM PreviousMetrics

ORDER BY Sort_Order;


SELECT

COUNT(*) AS Total_Customers,

SUM(ChurnFlag) AS Churned_Customers,

ROUND(
    AVG(ChurnFlag) * 100,
    2
) AS Churn_Rate,

ROUND(
    AVG(MonthlyCharges),
    2
) AS Average_Monthly_Charges
FROM customer_churn

WHERE MonthlyCharges > (

SELECT AVG(MonthlyCharges)

FROM customer_churn
);

WITH ServiceUsage AS (

SELECT 'OnlineSecurity' AS Service,
       OnlineSecurity AS Status, ChurnFlag
FROM customer_churn

UNION ALL

SELECT 'OnlineBackup', OnlineBackup, ChurnFlag
FROM customer_churn

UNION ALL

SELECT 'DeviceProtection', DeviceProtection, ChurnFlag
FROM customer_churn

UNION ALL

SELECT 'TechSupport', TechSupport, ChurnFlag
FROM customer_churn

UNION ALL

SELECT 'StreamingTV', StreamingTV, ChurnFlag
FROM customer_churn

UNION ALL

SELECT 'StreamingMovies', StreamingMovies, ChurnFlag
FROM customer_churn
),

ServiceSummary AS (

SELECT
    Service,
    Status,

    CASE WHEN ChurnFlag = 1
         THEN 'Yes' ELSE 'No' END AS Churn_Status,

    COUNT(*) AS Customers

FROM ServiceUsage

GROUP BY Service, Status, ChurnFlag
),

ChurnTotals AS (

SELECT
    Churn AS Churn_Status,
    COUNT(*) AS Total_Customers

FROM customer_churn

GROUP BY Churn
)

SELECT

s.Service,
s.Status,
s.Churn_Status,
s.Customers,
t.Total_Customers,

ROUND(
    s.Customers * 100.0 / t.Total_Customers,
    2
) AS Percentage_Within_Churn_Status
FROM ServiceSummary s

JOIN ChurnTotals t

ON s.Churn_Status = t.Churn_Status
ORDER BY
s.Service,
s.Status,
s.Churn_Status;
