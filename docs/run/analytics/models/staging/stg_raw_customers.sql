
  
  create view "prod"."staging"."stg_raw_customers__dbt_tmp" as (
    
WITH trimmed AS( 
SELECT
    TRIM(customer_id) AS customer_id,
    TRIM(customer_name) AS customer_name,
    LOWER(TRIM(email)) AS email,
    TRIM(city) AS city,
    record_source,
    load_datetime
FROM '../data/erp/raw_customers.csv'
WHERE customer_id IS NOT NULL
  AND TRIM(customer_id) <> '')
SELECT * FROM trimmed

  );
