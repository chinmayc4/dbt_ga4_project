with 

source as (

    select * from {{ source('crm', 'CRM_USERS') }}

),

renamed as (

    select
        user_id,
        name,
        email,
        signup_date,
        country,
        device_type,
        acquisition_channel

    from source

)

select * from renamed