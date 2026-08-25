
    
    

with all_values as (

    select
        kpi_name as value_field,
        count(*) as n_records

    from "postgres"."public_pipedrive_analytics"."int_sales_call_activity"
    group by kpi_name

)

select *
from all_values
where value_field not in (
    'Sales Call 1','Sales Call 2'
)


