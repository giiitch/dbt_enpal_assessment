
    
    

with all_values as (

    select
        funnel_step as value_field,
        count(*) as n_records

    from "postgres"."public_pipedrive_analytics"."int_sales_call_activity"
    group by funnel_step

)

select *
from all_values
where value_field not in (
    '2.1','3.1'
)


