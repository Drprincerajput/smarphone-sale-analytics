-- models/marts/mart_smartphone_sales.sql

WITH aggregated_sales AS (
    SELECT
        brand,
        country,
        COUNT(sale_id) AS total_sales,
        SUM(price_usd) AS total_revenue_usd,
        AVG(price_usd) AS average_price_usd
    FROM
        {{ ref('stg_smartphone_sales') }}
    GROUP BY
        brand,
        country
),

final AS (
    SELECT
        agg.brand,
        info.origin_country, -- Adding the origin country
        agg.country AS sale_country,
        agg.total_sales,
        agg.total_revenue_usd,
        ROUND({{ convert_currency('agg.total_revenue_usd', 0.93) }}, 2) AS total_revenue_eur,
        ROUND(agg.average_price_usd, 2) AS average_price_usd
    FROM
        aggregated_sales AS agg
    -- Joining our mart model with the seed data
    LEFT JOIN {{ ref('brand_info') }} AS info
        ON agg.brand = info.brand
)

SELECT * FROM final
