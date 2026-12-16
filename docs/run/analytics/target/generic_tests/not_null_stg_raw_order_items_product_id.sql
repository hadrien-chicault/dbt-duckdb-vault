
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select product_id
from "prod"."staging"."stg_raw_order_items"
where product_id is null



  
  
      
    ) dbt_internal_test