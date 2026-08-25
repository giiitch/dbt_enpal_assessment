
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select reporting_time
from "postgres"."public_pipedrive_analytics"."int_sales_call_activity"
where reporting_time is null



  
  
      
    ) dbt_internal_test