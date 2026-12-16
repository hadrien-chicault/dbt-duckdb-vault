
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select PRODUCT_HK
from "prod"."staging"."stg_products_hashed"
where PRODUCT_HK is null



  
  
      
    ) dbt_internal_test