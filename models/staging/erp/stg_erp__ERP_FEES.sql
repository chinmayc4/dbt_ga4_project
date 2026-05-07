with 

source as (

    select * from {{ source('erp', 'ERP_FEES') }}

),

renamed as (

    select
        txn_id,
        processing_fee,
        service_fee,
        fx_fee,
        total_fee

    from source

)

select * from renamed