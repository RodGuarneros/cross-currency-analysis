-- we need to clean also the fct table 
select
    {{ clean_text("TXN_ID") }} as txn_id,
    {{ clean_text("CUSTOMER_ID") }} as customer_id,
    {{ clean_date("TXN_DATE") }} as txn_date,
    {{ clean_upper("SEND_CURRENCY") }} as send_currency,
    {{ clean_upper("RECEIVE_CURRENCY") }} as receive_currency,
    {{ clean_upper("AMOUNT_GBP") }} as amount_gbp,
FROM {{ source("raw_cross_currency", "TRANSACTIONS") }}
