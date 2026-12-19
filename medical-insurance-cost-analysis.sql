
-- =============================================
-- Medical Insurance Cost Analysis
-- Data: Kaggle - Medical Cost Personal Datasets (1,338 rows)
-- Tool: MySQL Workbench
-- =============================================

-- Preview the data
SELECT * FROM insurance LIMIT 10;

-- --------------------------------------------
-- Q1. How many policyholders are there, and what are the average, minimum and maximum charges? 
-- Answer: 1,338 policyholders; avg 13,270, ranging from 1,122 to 63,770.

SELECT 
	COUNT(*) AS total_people,
    ROUND(AVG(charges), 2) AS av_charges, 
    ROUND(MIN(charges), 2) AS min_charges, 
    ROUND(MAX(charges), 2) AS max_charges
 FROM insurance;
 
 -- --------------------------------------------
 -- Q2. How much more do smokers pay than non-smokers? 
-- Answer: Smokers average 32,050 vs non-smokers 8,434, about 3.8x higher.
 
 SELECT 
	ROUND(AVG(CASE WHEN smoker = 'yes' THEN charges END), 2) AS av_smoker,
    ROUND(AVG(CASE WHEN smoker = 'no' THEN charges END), 2) AS av_non_smoker,
    ROUND(AVG(CASE WHEN smoker = 'yes' THEN charges END) 
        / AVG(CASE WHEN smoker = 'no' THEN charges END), 2) AS times_higher
FROM insurance;
 
 -- --------------------------------------------
-- Q3. Which age group has the highest charges?
-- Answer: 51+ (avg 18,085), about 2x the 18-30 group (avg 9,398). 

SELECT 
	CASE 
		WHEN age <= 30 THEN '18-30'
        WHEN age <= 50 THEN '31-50'
        ELSE '51+'
	END AS age_group,
    COUNT(*) AS total_policyholders,
    ROUND(AVG(charges), 2) AS av_charges
FROM insurance
GROUP BY age_group
ORDER BY av_charges DESC;

-- --------------------------------------------
-- Q4. Do policyholders with a BMI of 30+ (obese) pay more? 
-- Answer:  Yes. BMI 30+ averages 15,552 vs 10,713 for BMI under 30, about 45% higher.

SELECT
	CASE
		WHEN bmi >= 30 THEN '30+'
        ELSE 'Under 30'
	END AS bmi_group,
    COUNT(*) AS total_policyholders,
    ROUND(AVG(charges), 2) AS av_charges 
FROM insurance
GROUP BY bmi_group;

-- --------------------------------------------
-- Q5. Do smoking and high BMI together create the highest-risk group?
-- Answer: Yes. Smokers with BMI 30+ average 41,558, 5.2x non-smokers with BMI under 30.

SELECT 
	smoker,
    CASE 
		WHEN bmi >= 30 THEN '30+'
        ELSE 'Under 30'
	END AS bmi_group,
	ROUND(AVG(charges), 2) AS av_charges
FROM insurance
GROUP BY smoker, bmi_group
ORDER BY av_charges;
		