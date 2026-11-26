-- Q10: How much money are we making (and losing) from Month-to-Month customers, the group with the highest churn rate (45.84% from Q2)
SELECT
    churn_label,
    COUNT(*) AS customer_count,
    ROUND(SUM(monthly_charge)::numeric, 2) AS total_monthly_revenue,
    ROUND((SUM(monthly_charge) * 12)::numeric, 2) AS total_annual_revenue
FROM telco_customers
WHERE contract = 'Month-to-Month'
GROUP BY churn_label
ORDER BY churn_label;