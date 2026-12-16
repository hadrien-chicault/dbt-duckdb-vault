
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select CUSTOMER_HK
from "prod"."vault"."link_order_customer"
where CUSTOMER_HK is null



  
  
      
    ) dbt_internal_test