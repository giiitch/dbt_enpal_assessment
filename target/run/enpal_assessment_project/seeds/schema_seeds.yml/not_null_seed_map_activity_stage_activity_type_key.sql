
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select activity_type_key
from "postgres"."public_pipedrive_analytics"."seed_map_activity_stage"
where activity_type_key is null



  
  
      
    ) dbt_internal_test