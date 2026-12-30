/*
PROJECT: Telco Customer Churn Analysis
TOOLS: MySQL
DATABASE: telco_churn_db
SOURCE TABLE: pwr_original

Purpose:
Explore customer churn patterns, identify higher-risk customer segments,
and validate the imported dataset.

Safety:
This script uses SELECT statements, SHOW COLUMNS, and USE only.
It does not create, update, or delete database records.
*/

USE telco_churn_db;

-- =========================================================
-- SECTION 1: DATA UNDERSTANDING
-- =========================================================

-- 1. Preview a small sample of the source data
SELECT *
FROM telco_churn_db.pwr_original
LIMIT 10;

-- 2. Count total rows
SELECT COUNT(*) AS total_rows
FROM telco_churn_db.pwr_original;

-- 3. Count unique customer IDs
SELECT COUNT(DISTINCT customerID) AS unique_customers
FROM pwr_original;

-- 4. Review table columns and data types
SHOW COLUMNS FROM telco_churn_db.pwr_original;


-- =========================================================
-- SECTION 2: OVERALL CUSTOMER CHURN
-- =========================================================

-- 5. Number of customers by churn status
SELECT
    Churn,
    COUNT(*) AS customer_count
FROM telco_churn_db.pwr_original
GROUP BY Churn
ORDER BY Churn;

-- 6. Overall churn rate
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS retained_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn_db.pwr_original;


-- =========================================================
-- SECTION 3: CHURN BY CUSTOMER CHARACTERISTICS
-- =========================================================

-- 7. Churn by gender
SELECT
    gender,
    Churn,
    COUNT(*) AS customer_count
FROM telco_churn_db.pwr_original
GROUP BY gender, Churn
ORDER BY gender, Churn;

-- 8. Churn by contract type
SELECT
    Contract,
    Churn,
    COUNT(*) AS customer_count,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn_db.pwr_original
GROUP BY Contract, Churn
ORDER BY Contract, Churn;

-- 9. Churn by payment method
SELECT
    PaymentMethod,
    Churn,
    COUNT(*) AS customer_count,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn_db.pwr_original
GROUP BY PaymentMethod, Churn
ORDER BY PaymentMethod, Churn;

-- 10. Churn by internet service
SELECT
    InternetService,
    Churn,
    COUNT(*) AS customer_count,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn_db.pwr_original
GROUP BY InternetService, Churn
ORDER BY InternetService, Churn;

-- 11. Churn by tenure group
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49-72 months'
    END AS tenure_group,
    Churn,
    COUNT(*) AS customer_count,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn_db.pwr_original
GROUP BY tenure_group, Churn
ORDER BY
    CASE tenure_group
        WHEN '0-12 months' THEN 1
        WHEN '13-24 months' THEN 2
        WHEN '25-48 months' THEN 3
        ELSE 4
    END,
    Churn;

-- 12. Churn by senior-citizen status
SELECT
    SeniorCitizen,
    Churn,
    COUNT(*) AS customer_count,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn_db.pwr_original
GROUP BY SeniorCitizen, Churn
ORDER BY SeniorCitizen, Churn;

-- 13. Churn by gender and senior-citizen status
SELECT
    gender,
    SeniorCitizen,
    Churn,
    COUNT(*) AS customer_count
FROM telco_churn_db.pwr_original
GROUP BY gender, SeniorCitizen, Churn
ORDER BY gender, SeniorCitizen, Churn;


-- =========================================================
-- SECTION 4: CUSTOMER CHARGES
-- =========================================================

-- 14. Average monthly charges by churn status
SELECT
    Churn,
    COUNT(*) AS customer_count,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM telco_churn_db.pwr_original
GROUP BY Churn
ORDER BY Churn;

-- 15. Average total charges by churn status
SELECT
    Churn,
    COUNT(*) AS customer_count,
    ROUND(AVG(TotalCharges), 2) AS avg_total_charges
FROM telco_churn_db.pwr_original
GROUP BY Churn
ORDER BY Churn;


-- =========================================================
-- SECTION 5: HIGH-RISK CUSTOMER SEGMENT
-- =========================================================

-- 16. Compare churn across contract, payment method, and internet service.
-- Groups with fewer than 50 customers are excluded to reduce very small groups.
SELECT
    Contract,
    PaymentMethod,
    InternetService,
    COUNT(*) AS customer_count,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn_db.pwr_original
GROUP BY Contract, PaymentMethod, InternetService
HAVING COUNT(*) >= 50
ORDER BY churn_rate_pct DESC, customer_count DESC;

-- 17. Profile the highest-risk segment identified in the analysis:
-- Month-to-month + Electronic check + Fiber optic.
SELECT
    COUNT(*) AS customer_count,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct,
    ROUND(AVG(tenure), 1) AS avg_tenure_months,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
    ROUND(AVG(TotalCharges), 2) AS avg_total_charges
 FROM telco_churn_db.pwr_original
WHERE Contract = 'Month-to-month'
  AND PaymentMethod = 'Electronic check'
  AND InternetService = 'Fiber optic';


-- =========================================================
-- SECTION 6: DATA QUALITY AND VALIDATION
-- =========================================================

-- 18. Check total rows and missing values in key numeric/ID fields
SELECT
    COUNT(*) AS total_rows,
    SUM(customerID IS NULL OR TRIM(customerID) = '') AS missing_customer_ids,
    SUM(tenure IS NULL) AS missing_tenure,
    SUM(MonthlyCharges IS NULL) AS missing_monthly_charges,
    SUM(TotalCharges IS NULL) AS missing_total_charges
FROM telco_churn_db.pwr_original ;

-- 19. Check for duplicate customer IDs.
-- A correct result for unique customer records is zero returned rows.
SELECT
    customerID,
    COUNT(*) AS occurrences
FROM telco_churn_db.pwr_original
GROUP BY customerID
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

-- 20. Check numeric ranges
SELECT
    MIN(tenure) AS min_tenure,
    MAX(tenure) AS max_tenure,
    MIN(MonthlyCharges) AS min_monthly_charges,
    MAX(MonthlyCharges) AS max_monthly_charges,
    MIN(TotalCharges) AS min_total_charges,
    MAX(TotalCharges) AS max_total_charges
FROM telco_churn_db.pwr_original;

-- 21. Check missing values in the categorical columns
SELECT
    SUM(gender IS NULL) AS missing_gender,
    SUM(Partner IS NULL) AS missing_partner,
    SUM(Dependents IS NULL) AS missing_dependents,
    SUM(PhoneService IS NULL) AS missing_phone,
    SUM(InternetService IS NULL) AS missing_internet,
    SUM(Contract IS NULL) AS missing_contract,
    SUM(PaymentMethod IS NULL) AS missing_payment,
    SUM(Churn IS NULL) AS missing_churn
FROM telco_churn_db.pwr_original;

-- 22. Check customer counts by internet service
SELECT
    InternetService,
    COUNT(*) AS customer_count
FROM telco_churn_db.pwr_original
GROUP BY InternetService
ORDER BY customer_count DESC;

-- 23. Check customer counts by gender
SELECT
    gender,
    COUNT(*) AS customer_count
FROM telco_churn_db.pwr_original
GROUP BY gender
ORDER BY customer_count DESC;

-- 24. Check combinations of Partner, Dependents, and PhoneService
SELECT
    Partner,
    Dependents,
    PhoneService,
    COUNT(*) AS customer_count
FROM telco_churn_db.pwr_original
GROUP BY Partner, Dependents, PhoneService
ORDER BY customer_count DESC;

-- 25. Check distinct category values for important categorical columns.
-- This helps identify unexpected labels or spelling variations.
SELECT 'gender' AS column_name, CAST(gender AS CHAR) AS category_value,
       COUNT(*) AS customer_count
FROM telco_churn_db.pwr_original
GROUP BY gender
UNION ALL
SELECT 'Partner', CAST(Partner AS CHAR), COUNT(*)
FROM telco_churn_db.pwr_original
GROUP BY Partner
UNION ALL
SELECT 'Dependents', CAST(Dependents AS CHAR), COUNT(*)
FROM telco_churn_db.pwr_original
GROUP BY Dependents
UNION ALL
SELECT 'PhoneService', CAST(PhoneService AS CHAR), COUNT(*)
FROM telco_churn_db.pwr_original
GROUP BY PhoneService
UNION ALL
SELECT 'InternetService', CAST(InternetService AS CHAR), COUNT(*)
FROM telco_churn_db.pwr_original
GROUP BY InternetService
UNION ALL
SELECT 'Contract', CAST(Contract AS CHAR), COUNT(*)
FROM telco_churn_db.pwr_original
GROUP BY Contract
UNION ALL
SELECT 'PaymentMethod', CAST(PaymentMethod AS CHAR), COUNT(*)
FROM telco_churn_db.pwr_original
GROUP BY PaymentMethod
UNION ALL
SELECT 'Churn', CAST(Churn AS CHAR), COUNT(*)
FROM telco_churn_db.pwr_original
GROUP BY Churn
ORDER BY column_name, category_value;


-- =========================================================
-- END OF ANALYSIS
-- =========================================================
