with 

source as (

    select * from {{ source('erp', 'ERP_REFUNDS') }}

),

renamed as (

    select
        refund_id,
        txn_id,
        refund_amount,
        refund_date,
        reason

    from source

)

select * from renamed