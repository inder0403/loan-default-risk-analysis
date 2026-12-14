-- 1. Overall portfolio KPIs
SELECT
  COUNT(*) AS total_loans,
  SUM(`Default`) AS defaulted_loans,
  ROUND(AVG(`Default`) * 100, 2) AS default_rate_pct,
  ROUND(SUM(LoanAmount), 2) AS total_loan_exposure,
  ROUND(SUM(CASE WHEN `Default` = 1 THEN LoanAmount ELSE 0 END), 2) AS defaulted_loan_exposure,
  ROUND(AVG(LoanAmount), 2) AS avg_loan_amount
FROM `project-d5f555d8-7245-4f37-b0a.loan_default_risk.loans_cleaned`;

-- 2. Default rate and exposure by credit score band
SELECT
  credit_band,
  COUNT(*) AS total_loans,
  SUM(`Default`) AS defaulted_loans,
  ROUND(SAFE_DIVIDE(SUM(`Default`), COUNT(*)) * 100, 2) AS default_rate_pct,
  ROUND(SUM(LoanAmount), 2) AS total_loan_exposure,
  ROUND(SUM(CASE WHEN `Default` = 1 THEN LoanAmount ELSE 0 END), 2) AS defaulted_loan_exposure
FROM `project-d5f555d8-7245-4f37-b0a.loan_default_risk.loans_cleaned`
GROUP BY credit_band
ORDER BY default_rate_pct DESC;

-- 3. Loan purpose ranked by default rate and share of defaulted exposure
WITH purpose_summary AS (
  SELECT
    LoanPurpose,
    COUNT(*) AS total_loans,
    SUM(`Default`) AS defaulted_loans,
    ROUND(SAFE_DIVIDE(SUM(`Default`), COUNT(*)) * 100, 2) AS default_rate_pct,
    ROUND(SUM(CASE WHEN `Default` = 1 THEN LoanAmount ELSE 0 END), 2) AS defaulted_loan_exposure
  FROM `project-d5f555d8-7245-4f37-b0a.loan_default_risk.loans_cleaned`
  GROUP BY LoanPurpose
)
SELECT
  LoanPurpose,
  total_loans,
  defaulted_loans,
  default_rate_pct,
  defaulted_loan_exposure,
  ROUND(
    SAFE_DIVIDE(defaulted_loan_exposure, SUM(defaulted_loan_exposure) OVER()) * 100,
    2
  ) AS pct_of_total_defaulted_exposure,
  RANK() OVER (ORDER BY default_rate_pct DESC) AS risk_rank_by_rate
FROM purpose_summary
ORDER BY default_rate_pct DESC;

-- 4. Quick risk tier check combining credit_band and dti_band
-- (Verify exact label spacing in your table before running)
SELECT
  credit_band,
  dti_band,
  CASE
    WHEN credit_band = 'Poor (300-579)' AND dti_band = 'High DTI (>0.65)' THEN 'High Risk Focus'
    WHEN credit_band IN ('Poor (300-579)', 'Fair (580-669)') OR dti_band = 'High DTI (>0.65)' THEN 'Moderate Risk'
    ELSE 'Lower Risk'
  END AS risk_watch_tier,
  COUNT(*) AS total_loans,
  ROUND(SAFE_DIVIDE(SUM(`Default`), COUNT(*)) * 100, 2) AS default_rate_pct
FROM `project-d5f555d8-7245-4f37-b0a.loan_default_risk.loans_cleaned`
GROUP BY credit_band, dti_band, risk_watch_tier
ORDER BY default_rate_pct DESC;