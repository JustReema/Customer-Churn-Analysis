CREATE TABLE IF NOT EXISTS customer_churn (

customerID TEXT PRIMARY KEY,

gender TEXT,
SeniorCitizen INTEGER,
Partner TEXT,
Dependents TEXT,

tenure INTEGER,

PhoneService TEXT,
MultipleLines TEXT,
InternetService TEXT,
OnlineSecurity TEXT,
OnlineBackup TEXT,
DeviceProtection TEXT,
TechSupport TEXT,
StreamingTV TEXT,
StreamingMovies TEXT,

Contract TEXT,
PaperlessBilling TEXT,
PaymentMethod TEXT,

MonthlyCharges REAL,
TotalCharges REAL,

Churn TEXT,

TenureGroup TEXT,
MonthlyChargeSegment TEXT,
TotalServices INTEGER,

IsMonthToMonth INTEGER,
IsPaperlessBilling INTEGER,
IsAutomaticPayment INTEGER,
ChurnFlag INTEGER
);