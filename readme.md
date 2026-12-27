# Customer Churn Analysis

### End-to-End Data Analytics Project

## Project Overview

This project focuses on analyzing customer churn in the
telecommunications industry to identify patterns, understand customer
behavior, and uncover factors associated with customer attrition.

The project follows an end-to-end data analytics workflow, combining
Python, SQL, statistical analysis, and Power BI to transform raw
customer data into meaningful business insights and actionable
recommendations.

## Business Problem

Customer churn is a major challenge for telecommunications companies.
Understanding why customers leave and identifying customer segments with
higher churn rates can help businesses improve retention strategies and
maintain long-term revenue.

This project explores customer data to answer key business questions:

-   What is the overall customer churn rate?
-   Which contract types are associated with higher churn?
-   Does payment method relate to customer churn?
-   How does customer tenure affect churn patterns?
-   Which internet services and additional services are associated with
    churn?
-   What customer segments should businesses investigate for retention
    initiatives?

## Dataset

-   **Dataset:** Telco Customer Churn
-   **Original Source:** IBM Sample Data
-   **Kaggle Distribution:** [Telco Customer Churn
    Dataset](https://www.kaggle.com/datasets/blastchar/telco-customer-churn)
-   **Total Records:** 7,043
-   **Original Columns:** 21
-   **Processed Columns:** 28

The dataset contains customer demographics, account information,
subscribed services, billing details, tenure, and churn status.

*Dataset attribution: IBM Sample Data. Kaggle distribution credited to
blastchar. Please review the applicable dataset terms before
redistributing the raw data.*

## Tools & Technologies

  Tool                   Purpose
  ---------------------- ---------------------------------------
  Python                 Data cleaning and analysis
  Pandas                 Data manipulation and preparation
  Matplotlib & Seaborn   Data visualization
  SciPy                  Statistical testing
  SQLite                 Database management
  SQL                    Data validation and business analysis
  Power BI               Interactive dashboards
  Jupyter Notebook       Python development environment

## Project Workflow

### 1. Data Cleaning & Preparation -- Python

-   Inspected dataset structure and data quality.
-   Handled missing values in `TotalCharges`.
-   Checked duplicate records and customer IDs.
-   Validated numerical and categorical fields.
-   Created additional analytical features:
    -   `TenureGroup`
    -   `MonthlyChargeSegment`
    -   `TotalServices`
    -   `IsMonthToMonth`
    -   `IsPaperlessBilling`
    -   `IsAutomaticPayment`
    -   `ChurnFlag`

### 2. Exploratory Data Analysis (EDA)

Analyzed customer churn across:

-   Contract types.
-   Payment methods.
-   Internet service types.
-   Customer tenure groups.
-   Monthly charge segments.
-   Additional services.
-   Total number of services.

### 3. Statistical Analysis

Applied statistical techniques to investigate relationships and
differences between churned and retained customers:

-   Chi-Square Test of Independence.
-   Cramér's V Effect Size.
-   Mann--Whitney U Test.
-   Spearman Correlation.
-   Benjamini--Hochberg False Discovery Rate Adjustment.

### 4. SQL Analysis -- SQLite

Created and queried a relational database to validate data and generate
business insights.

SQL techniques included:

-   Data quality checks.
-   Aggregations and grouping.
-   Common Table Expressions (CTEs).
-   Joins and subqueries.
-   Window functions.
-   Ranking and customer comparisons.

### 5. Power BI Dashboard

Developed a four-page interactive dashboard:

  -----------------------------------------------------------------------
  Dashboard Page                      Description
  ----------------------------------- -----------------------------------
  Customer Overview                   Overall customer metrics and churn
                                      performance

  Churn Drivers                       Analysis of contract, payment, and
                                      internet service

  Customer Behavior & Services        Customer tenure, charges, and
                                      service usage

  Customer Segmentation               Customer groups and churn patterns
  -----------------------------------------------------------------------

## Key Findings

### Overall Customer Metrics

  Metric                 Result
  -------------------- --------
  Total Customers         7,043
  Churned Customers       1,869
  Retained Customers      5,174
  Churn Rate             26.54%
  Retention Rate         73.46%

### Major Churn Patterns

**Contract Type** - Month-to-month: 42.71% - One year: 11.27% - Two
year: 2.83%

**Payment Method** - Electronic check: 45.29% - Mailed check: 19.11% -
Bank transfer (automatic): 16.71% - Credit card (automatic): 15.24%

**Internet Service** - Fiber optic: 41.89% - DSL: 18.96% - No internet
service: 7.40%

**Customer Tenure** - 0--12 months: 47.44% - 13--24 months: 28.71% -
25--48 months: 20.39% - 49--60 months: 14.42% - 61--72 months: 6.61%

### Statistical Findings

-   14 out of 16 categorical features showed statistically significant
    associations with churn after false discovery rate adjustment.
-   Contract type had the strongest categorical association with churn
    (Cramér's V = 0.410).
-   Tenure, Monthly Charges, and Total Charges showed statistically
    significant distribution differences between churned and retained
    customers.
-   TotalServices did not show a statistically significant distribution
    difference in the Mann--Whitney U test.

*These findings describe statistical associations and observed patterns;
they do not establish causation.*

## Business Recommendations

Based on the analysis, the following recommendations were identified:

1.  Improve onboarding and retention initiatives for customers during
    their first year.
2.  Encourage suitable longer-term contract options.
3.  Investigate the high churn rate among electronic-check users.
4.  Evaluate the customer experience for fiber optic subscribers.
5.  Increase awareness of relevant additional services, particularly
    Online Security and Tech Support.
6.  Use customer segmentation to support more targeted retention
    campaigns.

## Project Structure

``` text
Customer-Churn-Analysis/
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── exports/
│
├── notebooks/
│   └── Customer_Churn_Analysis.ipynb
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_quality.sql
│   ├── 03_churn_analysis.sql
│   └── 04_business_insights.sql
│
├── dashboard/
│   └── Customer_Churn_Dashboard.pbix
│
├── report/
│   └── Customer_Churn_Analysis_Report.pdf
│
│
└── README.md
```

## Skills Demonstrated

-   Data Cleaning and Preparation
-   Exploratory Data Analysis
-   Python Data Analysis
-   Statistical Hypothesis Testing
-   SQL Database Analysis
-   Data Visualization
-   Power BI Dashboard Development
-   DAX Measures
-   Customer Segmentation
-   Business Insights and Recommendations

## Conclusion

This project demonstrates an end-to-end data analytics workflow, from
data cleaning and statistical analysis to SQL-based investigation and
interactive Power BI reporting.

By combining multiple analytical tools and techniques, the project
transforms customer data into meaningful insights that can support
data-driven business decisions and customer retention strategies.


**Author:** Reema Alharbi | Remahamdan11@gmail.com