
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select ORDER_HK
from "prod"."vault"."hub_orders"
where ORDER_HK is null



  
  
      
    ) dbt_internal_test