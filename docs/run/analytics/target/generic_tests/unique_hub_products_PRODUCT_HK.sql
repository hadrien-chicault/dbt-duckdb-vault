
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    PRODUCT_HK as unique_field,
    count(*) as n_records

from "prod"."vault"."hub_products"
where PRODUCT_HK is not null
group by PRODUCT_HK
having count(*) > 1



  
  
      
    ) dbt_internal_test