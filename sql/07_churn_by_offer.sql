-- Q7: How does churn rate compare across promotional offers and customers with no offer?
SELECT
    CASE
        WHEN offer IS NULL OR offer = '' THEN 'No Offer'
        ELSE offer
    END AS offer_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct,
    ROUND(AVG(tenure_in_months)::numeric, 1) AS avg_tenure_months
FROM telco_customers
GROUP BY
    CASE
        WHEN offer IS NULL OR offer = '' THEN 'No Offer'
        ELSE offer
    END
ORDER BY churn_rate_pct DESC;