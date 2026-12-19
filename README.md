# Medical Insurance Cost Analysis

I used SQL and Excel to look at what affects medical insurance charges, using data on 1,338 policyholders from Kaggle.

## What I found

1. Smokers pay about 3.8 times more than non-smokers on average (32,050 vs 8,434).
2. Charges go up with age. People aged 51 and above pay about 92% more than people aged 18 to 30 (18,085 vs 9,398).
3. Smoking and a BMI of 30 or above together give the highest charges, an average of 41,558.
4. BMI on its own makes little difference for non-smokers (about 11% higher for BMI 30+), but for smokers a BMI of 30+ nearly doubles the charges (41,558 vs 21,363).

The average charge is 13,270, but the median is only 9,382. More than half of policyholders pay less than the average, and a smaller group with very high charges raises it.

## What this could mean for an insurer

- Smoking status looks like the most important factor for pricing, followed by age.
- BMI matters most when combined with smoking, so the two may be worth looking at together.

## Charts

![Smokers vs non-smokers](charts/avg_charges_by_smoker.png)

![Charges by age group](charts/avg_charges_by_age_group.png)

![Smoking and BMI together](charts/avg_charges_by_smoker_bmi.png)

![Distribution of charges](charts/charges_distribution.png)

## Data and tools

- Data: [Kaggle – Medical Cost Personal Datasets](https://www.kaggle.com/datasets/mirichoi0218/insurance) (age, sex, BMI, children, smoker, region, charges)
- MySQL for the analysis. All queries are in [medical-insurance-cost-analysis.sql](medical-insurance-cost-analysis.sql)
- Excel for the median and charts

## Limitations

- The sample is small (1,338 people) and from the US, so it may not apply elsewhere.
- This shows which groups pay more, not what causes the higher charges.
- There is no information on medical history or income.

## About me

I work as a financial analyst in insurance loss adjusting and forensic accounting, and I'm building my skills in SQL and data analysis.
