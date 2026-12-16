
  
  create view "prod"."staging"."stg_raw_order_items__dbt_tmp" as (
    
WITH trimmed AS (
    SELECT
        TRIM(order_id) AS order_id,
        TRIM(product_id) AS product_id,
        TRY_CAST(quantity AS INTEGER) AS quantity,
        TRY_CAST(unit_price AS DECIMAL(12,2)) AS unit_price,
        record_source,
        load_datetime
    FROM '../data/erp/raw_order_items.csv'
    WHERE order_id IS NOT NULL
      AND TRIM(order_id) <> ''
      AND product_id IS NOT NULL
      AND TRIM(product_id) <> ''
)
SELECT *
FROM trimmed
  );
