
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select CUSTOMER_HK
from "prod"."vault"."hub_customers"
where CUSTOMER_HK is null



  
  
      
    ) dbt_internal_test