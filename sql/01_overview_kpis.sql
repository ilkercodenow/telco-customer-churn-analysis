-- Q1: What are the overall customer, churn, satisfaction, and churned revenue metrics?
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct,
    ROUND(AVG(monthly_charge)::numeric, 2) AS avg_monthly_charge,
    ROUND(AVG(satisfaction_score)::numeric, 2) AS avg_satisfaction_score,
    ROUND(
        SUM(CASE WHEN churn_label = 'Yes' THEN total_revenue::numeric ELSE 0 END),
        2
    ) AS churned_total_revenue
FROM telco_customers;