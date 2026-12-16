
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select LINK_ORDER_CUSTOMER_HK
from "prod"."vault"."link_order_customer"
where LINK_ORDER_CUSTOMER_HK is null



  
  
      
    ) dbt_internal_test