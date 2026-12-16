
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select CUSTOMER_HASHDIFF
from "prod"."vault"."sat_customers"
where CUSTOMER_HASHDIFF is null



  
  
      
    ) dbt_internal_test