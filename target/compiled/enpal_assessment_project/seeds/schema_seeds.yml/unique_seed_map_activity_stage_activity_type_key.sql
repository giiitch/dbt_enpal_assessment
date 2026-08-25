
    
    

select
    activity_type_key as unique_field,
    count(*) as n_records

from "postgres"."public_pipedrive_analytics"."seed_map_activity_stage"
where activity_type_key is not null
group by activity_type_key
having count(*) > 1


