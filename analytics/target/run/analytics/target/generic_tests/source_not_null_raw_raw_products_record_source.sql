
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select record_source
from '../data/erp/raw_products.csv'
where record_source is null



  
  
      
    ) dbt_internal_test