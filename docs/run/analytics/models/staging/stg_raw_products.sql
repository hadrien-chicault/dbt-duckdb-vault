
  
  create view "prod"."staging"."stg_raw_products__dbt_tmp" as (
    
WITH trimmed AS (
    SELECT
        TRIM(product_id) AS product_id,
        TRIM(product_name) AS product_name,
        TRY_CAST(unit_price AS DECIMAL(12,2)) AS price,
        record_source,
        load_datetime
    FROM '../data/erp/raw_products.csv'
    WHERE product_id IS NOT NULL
      AND TRIM(product_id) <> ''
)
SELECT *
FROM trimmed
  );
