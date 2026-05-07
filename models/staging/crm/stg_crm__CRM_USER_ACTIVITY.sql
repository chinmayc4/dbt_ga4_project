with 

source as (

    select * from {{ source('crm', 'CRM_USER_ACTIVITY') }}

),

renamed as (

    select
        event_id,
        user_id,
        event_type,
        event_time,
        device

    from source

)

select * from renamed