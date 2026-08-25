
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select month
from "postgres"."public_pipedrive_analytics"."int_sales_call_activity"
where month is null



  
  
      
    ) dbt_internal_test