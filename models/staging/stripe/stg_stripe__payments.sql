
with source as (

    select * from {{ source('stripe', 'payment') }}

),

renamed as (

    select
    id as payment_id,
    orderid as order_id,
    paymentmethod as payment_method,
    status,
    -- amount is stored in cents, convert it to dollars
    amount / 100 as payment_amount,
    created as created_at, 
    _batched_at as loaded_at

    from source

)

select * from renamed