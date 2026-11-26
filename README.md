# Telco Customer Churn Analysis

This is a portfolio project I built while practicing SQL, Excel, and Power BI on a telco customer churn dataset (7,043 customers, 1,869 churned, 26.54% churn rate). I put it together to get hands-on experience moving from raw queries to a clean visual report rather than just finishing courses.

## Dashboard Preview

![Telco Customer Churn Dashboard](powerbi/dashboard_preview.png)

## What I Looked Into

I wrote 10 SQL queries (`01` through `10`) and cross-checked the numbers in an Excel summary sheet before building the Power BI view:

- **Overall numbers:** 7,043 total customers, 1,869 churned (26.54%), $64.76 average monthly charge, 3.24 average satisfaction score, and $3,684,459.82 in total revenue from churned customers.
- **Contract type:** Month-to-month customers churn at 45.84%, compared to 10.71% for one-year and 2.55% for two-year contracts.
- **Tenure:** The 0–6 months group has the highest churn rate at 53.33% and drops steadily as tenure gets longer (14.04% at 25+ months).
- **Churn reasons:** Competitor offers/devices and support or service attitude show up near the top of the reasons people leave.
- **Month-to-month annual revenue:** Looking only at month-to-month customers, annualized charges from churned users ($1.45M) are slightly higher than from retained users ($1.39M).
- **Contract × tenure & cities:** A small matrix breaks down churn across contract and tenure buckets, and a map shows the top 10 cities by churned revenue (led by San Diego and Los Angeles).
- **A quirk I noticed in `satisfaction_score`:** Scores 1–2 line up with 100% churn and 4–5 with 0% churn in this dataset. That looks too clean to treat as a normal pre-churn signal in real life, so I kept it as a dataset observation rather than leaning on it.

## How the Dashboard Is Laid Out

- **Top row:** Title, three dropdown filters (`Contract Type`, `Offer Type`, `Internet Type`), and six KPI cards.
- **Middle & lower left:** Churn rate by contract, churn rate by tenure group, top 7 churn reasons, month-to-month annualized revenue (`Yes` vs. `No`), and a contract × tenure matrix.
- **Right side:** A map of the top 10 cities by churned revenue.

## What Is in This Repo

- `sql/` — 10 SQL queries (`01` to `10`).
- `excel/` — Excel summary workbook (`telco_kpi_summary.xlsx`) for checking metrics.
- `powerbi/` — The `.pbix` file and `dashboard_preview.png`.

## What I Took Away From It

Going through the full loop—writing queries, checking numbers in Excel, cleaning up a few fields in Power BI, and deciding what to cut or keep on one page—helped me see how quickly a dashboard gets cluttered if you try to show everything at once. Keeping the layout simple and highlighting only the main risk bars took more trial and error than I expected, especially with the matrix and OneDrive syncing along the way.
