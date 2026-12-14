{{ config(materialized='view') }}
WITH trimmed AS (
    SELECT
        TRIM(order_id) AS order_id,
        TRIM(customer_id) AS customer_id,
        order_date,
        TRIM(status) AS status,
        record_source,
        load_datetime
    FROM {{ source('raw', 'raw_orders') }}
    WHERE order_id IS NOT NULL
      AND TRIM(order_id) <> ''
)
SELECT *
FROM trimmed
