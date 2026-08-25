
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        funnel_step as value_field,
        count(*) as n_records

    from "postgres"."public_pipedrive_analytics"."int_deal_change_stage"
    group by funnel_step

)

select *
from all_values
where value_field not in (
    '1','2','3','4','5','6','7','8','9'
)



  
  
      
    ) dbt_internal_test