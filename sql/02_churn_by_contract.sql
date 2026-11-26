-- Q2: How do churn rate, average tenure, and monthly charges vary by contract type?
SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct,
    ROUND(AVG(tenure_in_months)::numeric, 1) AS avg_tenure_months,
    ROUND(AVG(monthly_charge)::numeric, 2) AS avg_monthly_charge
FROM telco_customers
GROUP BY contract
ORDER BY churn_rate_pct DESC;