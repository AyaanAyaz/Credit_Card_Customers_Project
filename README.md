# Credit Card Customer Churn Analysis & Dashboard

**End-to-End Data Analytics Capstone Project**  
Exploratory Data Analysis • Data Cleaning • SQL Business Insights • Interactive Power BI Dashboard

![Dashboard Screenshot](https://via.placeholder.com/800x450.png?text=Your+Power+BI+Dashboard+Screenshot)  
*(Replace this placeholder with actual screenshot of your final dashboard)*

## Project Overview

This project performs a complete **customer churn analysis** on a real-world credit card dataset (\~10,127 records).  
The goal was to understand **why customers are leaving** the bank, identify high-risk segments, and create actionable business insights.

### What I Did – Step by Step

1. **Data Acquisition & Initial Exploration**  
   - Downloaded the raw dataset from Kaggle  
   - Opened and explored in **Microsoft Excel** 

2. **Data Cleaning & Preparation in Python**  
   - Loaded data using **Pandas**  
   - Removed useless columns (Naive Bayes classifiers, CLIENTNUM)  
   - Handled "Unknown" values → converted to proper missing indicators  
   - Renamed columns to snake_case + lowercase for consistency  
   - Created churn flag (0/1) from `Attrition_Flag`  
   - Exported cleaned version for SQL & Power BI

3. **SQL – Business Questions & Insights**  
   - Imported cleaned data into **PostgreSQL**  
   - Wrote analytical queries to answer real business questions:  
     - Overall churn rate (\~16%)  
     - Churn by card category, income level, education  
     - Impact of inactivity months & transaction decline  
     - Average credit limit & utilization differences  
   - Identified strongest churn signals: high inactivity + transaction drop

4. **Interactive Dashboard in Power BI**  
   - Connected cleaned data  
   - Created **4 key KPI cards** with proper formatting (% signs, conditional colors)  
   - Built visuals:  
     - Donut chart → Churn distribution  
     - Bar/column charts → Churn by card & income  
     - Line/area chart → Transaction amount by age  
     - Added **4 interactive slicers**: card_category, gender, income_category, education_level  
   - Designed clean single-page layout with executive summary focus

## Key Business Insights

- Overall churn rate: **\~16%**
- Highest churn observed in **Blue card** holders
- Customers with **≥3 inactive months** in last 12 months show significantly higher attrition
- Sharp drop in transaction count (Q4 vs Q1) is a strong early warning signal
- Higher income & education levels generally show better retention

## Tech Stack Used

- **Data Exploration** → Microsoft Excel
- **Data Cleaning & Transformation** → Python (Pandas)
- **Database & Analytical Queries** → PostgreSQL
- **Visualization & Dashboard** → Power BI Desktop
- **Version Control** → Git + GitHub

## Repository Structure
