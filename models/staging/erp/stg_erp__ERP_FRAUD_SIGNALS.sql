with 

source as (

    select * from {{ source('erp', 'ERP_FRAUD_SIGNALS') }}

),

renamed as (

    select
        txn_id,
        ip_address,
        location,
        device_id,
        risk_score

    from source

)

select * from renamed