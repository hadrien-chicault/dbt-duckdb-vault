
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select LOAD_DATETIME
from "prod"."vault"."link_order_customer"
where LOAD_DATETIME is null



  
  
      
    ) dbt_internal_test