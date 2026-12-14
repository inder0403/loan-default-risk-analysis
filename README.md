# Loan Default Risk Analysis

In this project, I analyzed a dataset of 255,347 consumer loans to figure out what drives borrower defaults and where the highest financial exposure sits. Instead of just looking at default percentages on their own, I wanted to see how default rates compare against total loan amounts across different credit scores, income levels, debt-to-income (DTI) ratios, employment types, and loan purposes.

![Power BI Dashboard](visuals/dashboard.png)

## Tools Used
* **Python (Pandas / Jupyter Notebook):** Checked for missing values and duplicates, cleaned the data, and created binned categories (`credit_band`, `dti_band`, `income_band`, `loan_size_band`) for easier grouping.
* **SQL (Google BigQuery):** Calculated the overall portfolio baseline, grouped default rates by borrower traits, and wrote CTE queries to compare default counts against total defaulted exposure.
* **Power BI:** Built a one-page interactive dashboard using custom DAX measures, a fixed baseline reference line (`11.61%`), and slicers for loan purpose and employment type.

## What I Found
* **Overall Portfolio:** Out of **255,347 loans** worth **32.58B**, **29,653 loans** defaulted. That gives an overall baseline default rate of **11.61%** and **4.29B** in defaulted loan exposure.
* **Income & Credit Score:** Income showed the biggest gap in default risk—borrowers earning under 50k (`Low`) defaulted at **17.16%**, compared to **9.10%** for borrowers earning over 100k (`High`). Credit score followed a similar pattern, with `Poor (300–579)` credit defaulting at **12.47%** versus **10.18%** for `Very Good (740+)`.
* **Employment & DTI:** Unemployed applicants had a **13.55%** default rate, noticeably higher than full-time workers at **9.46%**. Borrowers with a `High DTI (>0.65)` also sat above the portfolio average at **12.31%**.
* **Loan Purpose & Exposure:** `Business` loans had both the highest default rate (**12.33%**) and the largest defaulted exposure (**907.68M**), followed closely by `Auto` loans (**11.88%**, **880.25M**). `Home` loans were the safest category at **10.23%** (**761.81M**).

## Takeaways & Next Steps
* **Focus on overlapping risk:** Borrowers who combine low income (`<50k`), poor credit, or unstable employment drive most of the above-average default rates. Tighter DTI limits or co-signer requirements for those overlapping segments would help reduce losses.
* **Watch Business and Auto portfolios closely:** Because these two categories carry the highest defaulted dollar/rupee exposure (`907.68M` and `880.25M`), even small improvements in early repayment tracking here would make a meaningful difference.

## Project Files
* `notebooks/loan_default_eda.ipynb` – Data cleaning and feature binning in Python
* `sql/loan_default_analysis.sql` – BigQuery SQL queries used for the analysis
* `dashboard/loan_default_dashboard.pbix` – Power BI report file
* `visuals/dashboard.png` – Screenshot of the final dashboard
