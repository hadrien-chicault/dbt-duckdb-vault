
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select PRODUCT_HK
from "prod"."vault"."sat_products"
where PRODUCT_HK is null



  
  
      
    ) dbt_internal_test