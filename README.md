# Telco Customer Churn Analysis

**Customer Churn Analysis using SQL and Power BI**

## 1. Project Objective

The objective of this project is to analyse customer churn in a telecommunications company using SQL and Power BI. The analysis focuses on identifying customer behaviour, understanding factors associated with customer churn, and presenting actionable business insights through an interactive dashboard.

## 2. Business Problem

Customer churn is a major challenge for telecommunication companies because losing existing customers can affect revenue and business growth.

This project aims to understand:

1. How many customers are leaving the company?
2. Which contract types have higher churn rates?
3. Does the payment method influence customer churn?
4. Which internet service categories experience higher churn?
5. How does customer tenure relate to churn?
6. Which customer segments require greater attention?

## 3. Dataset Description

The project uses the Telco Customer Churn dataset, which contains customer information from a telecommunications company.

- **Total Records:** 7,043 customers
- **Total Customers Churned:** 1,869
- **Total Customers Retained:** 5,174
- **Target Variable:** Churn (Yes/No)

### Key Dataset Attributes

- **Customer Demographics:** Gender, Senior Citizen, Partner, Dependents
- **Services:** Phone Service, Internet Service, Online Security, Online Backup, Streaming Services
- **Account Information:** Contract, Payment Method, Paperless Billing
- **Financial Information:** Monthly Charges, Total Charges
- **Customer Tenure:** Number of months with the company

## 4. Tools and Technologies

The following tools and technologies were used to perform the analysis:

- **MySQL:** Data exploration, data validation, aggregation, and customer churn analysis.
- **Power BI Desktop:** Interactive dashboard development and data visualization.
- **Power Query:** Data cleaning and transformation.
- **DAX:** Creating calculated measures and key performance indicators (KPIs).

## 5. Data Cleaning and Preparation

Data cleaning and preparation were performed using Power Query in Power BI.

The following steps were carried out:

1. Imported the Telco Customer Churn dataset into Power BI.
2. Checked column names and data types.
3. Reviewed missing and blank values.
4. Handled missing values in the TotalCharges column by replacing them with 0.
5. Checked customer records to ensure data consistency.
6. Prepared the cleaned dataset for analysis and visualization.

## 6. SQL Analysis

MySQL was used to explore the dataset, validate data quality, and analyse customer churn patterns.

The analysis included:

1. **Data Exploration:** Examined table structure, columns, and customer records.
2. **Data Validation:** Checked total records, unique customer IDs, duplicate records, and missing values.
3. **Customer Churn Analysis:** Calculated total customers, churned customers, retained customers, and overall churn rate.
4. **Contract Analysis:** Compared churn rates across month-to-month, one-year, and two-year contracts.
5. **Payment Method Analysis:** Analysed churn across different payment methods.
6. **Internet Service Analysis:** Compared churn among DSL, fiber optic, and customers without internet service.
7. **Tenure Analysis:** Examined how customer tenure relates to churn.
8. **Customer Segmentation:** Identified customer groups with higher churn rates.

## 7. Key Performance Indicators (KPIs)

The following KPIs were created using DAX in Power BI:

| KPI | Value |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Retained Customers | 5,174 |
| Overall Churn Rate | 26.54% |

These KPIs provide an overview of customer retention and churn performance.

## 8. Key Business Insights

The analysis revealed the following findings:

1. **Overall Churn:** 26.54% of customers discontinued their services.
2. **Contract Type:** Month-to-month customers had the highest churn rate at 42.71%.
3. **Payment Method:** Customers using electronic checks had a churn rate of 45.29%.
4. **Internet Service:** Fiber optic customers showed a churn rate of 41.89%.
5. **Customer Tenure:** Customers with 0–12 months of tenure had the highest churn rate at 47.44%.
6. **Senior Citizens:** Senior citizens had a higher churn rate (41.68%) compared with non-senior citizens (23.61%).

These findings highlight customer segments that may require greater attention from the business to improve retention.

## 9. Power BI Dashboard

An interactive Power BI dashboard was developed to present customer churn patterns and key business metrics.

### Dashboard Features

- KPI cards displaying total customers, churned customers, retained customers, and churn rate.
- Customer churn analysis by contract type.
- Churn analysis by customer tenure groups.
- Churn comparison across payment methods.
- Churn analysis by internet service type.
- Interactive slicers for Contract, Payment Method, and Internet Service.

The dashboard helps users explore customer churn patterns and identify high-risk customer segments.

## 10. Conclusion

This project provided an opportunity to analyse customer churn using SQL and Power BI.

Through data exploration, validation, analysis, and visualization, important factors associated with customer churn were identified.

The findings show that customers with month-to-month contracts, electronic check payments, fiber optic internet service, and shorter tenure have higher churn rates.

The project demonstrates practical skills in SQL querying, data cleaning, data analysis, DAX, and interactive dashboard development.

It also highlights how data analytics can support business understanding and customer retention strategies.

## Power BI Dashboard Preview

![Customer Churn Dashboard](Customer_Churn_Dashboard.png)
