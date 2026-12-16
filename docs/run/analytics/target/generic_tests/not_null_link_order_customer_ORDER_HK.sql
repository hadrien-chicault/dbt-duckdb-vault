
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select ORDER_HK
from "prod"."vault"."link_order_customer"
where ORDER_HK is null



  
  
      
    ) dbt_internal_test