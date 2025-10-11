-- tests/assert_avg_price_is_reasonable.sql

-- This test will fail if any brand has an average price greater than 2000.
-- This could indicate a data entry error or a problem with the currency conversion.

SELECT
    brand,
    AVG(price_usd) AS average_price
FROM
    {{ ref('stg_smartphone_sales') }}
GROUP BY
    brand
HAVING
    AVG(price_usd) > 2000
