-- models/staging/stg_smartphone_sales.sql

SELECT
    -- IDs and Keys
    sale_id,

    -- Model and Brand Information
    model,
    brand,
    color,

    -- Hardware Specifications
    -- Clean 'GB' suffix and cast to integer for RAM
    CAST(REPLACE(memory_ram, 'GB', '') AS INTEGER) AS memory_ram_gb,

    -- Clean 'GB' suffix and cast to integer for Storage
    CAST(REPLACE(storage, 'GB', '') AS INTEGER) AS storage_gb,

    -- Cast camera resolution to a numeric type
    CAST(camera_mp AS NUMERIC) AS camera_megapixels,

    -- Cast screen size to a numeric type
    CAST(screen_size_inches AS NUMERIC) AS screen_size_inches,

    -- Cast battery capacity to an integer
    CAST(battery_mah AS INTEGER) AS battery_mah,

    -- Financials
    -- Cast price to a numeric type for calculations
    CAST(price AS NUMERIC) AS price_usd,

    -- Sale and Location Details
    seller,
    -- Cast sale date string to an actual date type
    CAST(sale_date AS DATE) AS sale_date,
    country,
    city

FROM
    -- This 'source' function is how we reference the raw table defined in sources.yml
    {{ source('raw', 'smartphone_sales') }}
