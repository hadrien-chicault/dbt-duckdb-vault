{{ config(materialized='view') }}
WITH trimmed AS (
    SELECT
        TRIM(order_id) AS order_id,
        TRIM(product_id) AS product_id,
        TRY_CAST(quantity AS INTEGER) AS quantity,
        TRY_CAST(unit_price AS DECIMAL(12,2)) AS unit_price,
        record_source,
        load_datetime
    FROM {{ source('raw', 'raw_order_items') }}
    WHERE order_id IS NOT NULL
      AND TRIM(order_id) <> ''
      AND product_id IS NOT NULL
      AND TRIM(product_id) <> ''
)
SELECT *
FROM trimmed
