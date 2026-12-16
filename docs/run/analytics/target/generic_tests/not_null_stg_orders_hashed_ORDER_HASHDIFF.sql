
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select ORDER_HASHDIFF
from "prod"."staging"."stg_orders_hashed"
where ORDER_HASHDIFF is null



  
  
      
    ) dbt_internal_test