
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        kpi_name as value_field,
        count(*) as n_records

    from "postgres"."public_pipedrive_analytics"."int_deal_change_stage"
    group by kpi_name

)

select *
from all_values
where value_field not in (
    'Lead Generation','Qualified lead','Needs Assessment','Proposal/Quote Preparation','Negotiation','Closing','Implementation/Onboarding','Follow-up/Customer Success','Renewal/Expansion'
)



  
  
      
    ) dbt_internal_test