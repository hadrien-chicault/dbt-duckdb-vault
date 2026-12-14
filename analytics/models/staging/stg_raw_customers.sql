{{ config(materialized='view') }}
WITH trimmed AS( 
SELECT
    TRIM(customer_id) AS customer_id,
    TRIM(customer_name) AS customer_name,
    LOWER(TRIM(email)) AS email,
    TRIM(city) AS city,
    record_source,
    load_datetime
FROM {{ source('raw', 'raw_customers') }}
WHERE customer_id IS NOT NULL
  AND TRIM(customer_id) <> '')
SELECT * FROM trimmed

