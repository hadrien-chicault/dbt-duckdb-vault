
  
  create view "prod"."staging"."stg_raw_orders__dbt_tmp" as (
    
WITH trimmed AS (
    SELECT
        TRIM(order_id) AS order_id,
        TRIM(customer_id) AS customer_id,
        order_date,
        TRIM(status) AS status,
        record_source,
        load_datetime
    FROM '../data/erp/raw_orders.csv'
    WHERE order_id IS NOT NULL
      AND TRIM(order_id) <> ''
)
SELECT *
FROM trimmed
  );
