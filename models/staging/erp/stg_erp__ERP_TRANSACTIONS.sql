with 

source as (

    select * from {{ source('erp', 'ERP_TRANSACTIONS') }}

),

renamed as (

    select
        txn_id,
        user_id,
        txn_date,
        amount,
        currency,
        payment_method,
        merchant_id,
        status,
        fraud_flag

    from source

)

select * from renamed