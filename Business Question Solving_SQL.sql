-- Data Analysis --
-- Step: 2;
-- Solving Business Questions and pick Insights --

CREATE TABLE credit_card_customers (
    customer_age              INTEGER Primary Key,
    gender                    VARCHAR(10),          -- M/F
    dependent_count           INTEGER,
    education_level           VARCHAR(50),
    marital_status            VARCHAR(30),
    income_category           VARCHAR(50),
    card_category             VARCHAR(20),          -- Blue, Silver, Gold, Platinum
    months_on_book            INTEGER,
    total_relationship_count  INTEGER,
    months_inactive_12_mon    INTEGER,
    contacts_count_12_mon     INTEGER,
    credit_limit              NUMERIC(15,2),
    total_revolving_bal       NUMERIC(15,2),
    avg_open_to_buy           NUMERIC(15,2),
    total_amt_chng_q4_q1      NUMERIC(10,4),       -- change ratio, more decimals useful
    total_trans_amt           INTEGER,
    total_trans_ct            INTEGER,
    total_ct_chng_q4_q1       NUMERIC(10,4),
    avg_utilization_ratio     NUMERIC(10,4),
    churn                     INTEGER               -- 0 = Existing, 1 = Attrited
);

-- Checking our data
SELECT * FROM credit_card_customers

-- Now we are solving Business Questions:

-- Q1. What is the overall attrition_flag rate?

SELECT
     attrition_flag,
	 COUNT(*) as count,
	 Round(100.0 * Count(*) / SUM(COUNT(*)) OVER (), 2) as pct
FROM credit_card_customers
GROUP BY attrition_flag
ORDER BY attrition_flag;

-- Q2. attrition_flag rate by card category (Blue vs Silver vs Gold vs Platinum).

SELECT  
     card_category,
	 COUNT(*) as total,
	 SUM(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 ELSE 0 END) as attrition_flag,
	 ROUND(100.0 * SUM(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 ELSE 0 END) / COUNT(*), 2) attrition_pct
FROM credit_card_customers
GROUP BY card_category
ORDER BY attrition_pct DESC;

-- Q3. Average credit limit for attrition_flag vs non attrition_flag customers.

SELECT 
     attrition_flag,
     AVG(credit_limit) as avg_credit_limit,
	 COUNT(*) AS customers
FROM credit_card_customers
GROUP BY attrition_flag;

-- Q4. Transaction behavior: avg count & amount (Attrited vs Existing).

SELECT 
     attrition_flag,
	 ROUND(AVG(total_trans_ct),1) as avg_trans_count,
	 ROUND(AVG(total_trans_amt),0) as avg_trans_amount
FROM credit_card_customers
GROUP BY attrition_flag

-- Q5. attrition_flag rate by months inactive in last 12 months?

SELECT 
     months_inactive_12_mon,
	 COUNT(*) as total,
	 ROUND(100 * SUM(CASE WHEN attrition_flag = 'Attrited Customer' Then 1 ELSE 0 END) / COUNT(*), 1) as attriton_pct
FROM credit_card_customers
GROUP BY months_inactive_12_mon
ORDER BY months_inactive_12_mon;

-- Q6. attrition_flag rate by income category.

SELECT 
     income_category,
	 COUNT(*) as total,
	 ROUND(100 * SUM(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 ELSE 0 END) / COUNT(*), 1) as attrition_pct
FROM credit_card_customers
GROUP BY income_category
ORDER BY attrition_pct DESC;

-- Q7. Transaction change Q4 vs Q1 - big drop for attrition customers?

SELECT 
     attrition_flag,
	 AVG(total_ct_chng_q4_q1) as avg_count_change_ratio,
	 AVG(total_amt_chng_q4_q1) as avg_amount_change_ratio
FROM credit_card_customers
GROUP BY attrition_flag;

-- Q8. attrition_flag rate by age group.

SELECT 
    CASE 
        WHEN customer_age < 30 THEN 'Under 30'
        WHEN customer_age BETWEEN 30 AND 39 THEN '30-39'
        WHEN customer_age BETWEEN 40 AND 49 THEN '40-49'
        WHEN customer_age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+' 
    END AS age_group,
    COUNT(*) AS total,
    ROUND(100.0 * SUM(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM credit_card_customers
GROUP BY age_group
ORDER BY attrition_pct DESC;

-- Q9. Does having more products/relationships reduce attrition_flag?

SELECT 
     total_relationship_count,
	 COUNT(*) as total,
	 ROUND(100 * SUM(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 ELSE 0 END ) / COUNT(*), 1 ) as attrition_pct
FROM credit_card_customers
GROUP BY total_relationship_count
ORDER BY total_relationship_count;

-- Q10. High-risk combo: inactive months + low transactions.

SELECT 
    months_inactive_12_mon,
    CASE 
        WHEN total_trans_ct <= 30 THEN '≤30'
        WHEN total_trans_ct <= 50 THEN '31-50'
        WHEN total_trans_ct <= 80 THEN '51-80'
        ELSE '>80'
    END AS trans_ct_bucket,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(CASE WHEN attrition_flag = 'Attrited Customer' THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_pct
FROM credit_card_customers
GROUP BY months_inactive_12_mon, 
         CASE 
             WHEN total_trans_ct <= 30 THEN '≤30'
             WHEN total_trans_ct <= 50 THEN '31-50'
             WHEN total_trans_ct <= 80 THEN '51-80'
             ELSE '>80'
         END
ORDER BY attrition_pct DESC
LIMIT 10;

-- THE END OF THIS STEP --
-- NOW WE ARE GOING TO VISUALIZE OUR DATA SET --
