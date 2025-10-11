-- analyses/monthly_sales_trends.sql

-- This analysis shows the total number of sales and revenue
-- for each brand, aggregated by month.

SELECT
    DATE_TRUNC('month', sale_date)::DATE AS sale_month,
    brand,
    COUNT(sale_id) AS total_units_sold,
    SUM(price_usd) AS monthly_revenue_usd
FROM
    {{ ref('stg_smartphone_sales') }}
GROUP BY
    1, 2
ORDER BY
    1, 2
