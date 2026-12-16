
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select CUSTOMER_HASHDIFF
from "prod"."staging"."stg_customers_hashed"
where CUSTOMER_HASHDIFF is null



  
  
      
    ) dbt_internal_test