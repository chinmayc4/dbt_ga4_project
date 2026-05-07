with 

source as (

    select * from {{ source('erp', 'ERP_MERCHANTS') }}

),

renamed as (

    select
        merchant_id,
        merchant_name,
        category,
        country,
        onboard_date,
        risk_score

    from source

)

select * from renamed