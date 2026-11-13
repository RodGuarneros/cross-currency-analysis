-- we are not interested in nulls, they have information also,
-- a suspicious behavior could be asociated with customer not with transaction
SELECT
    {{ clean_text('FLAG_ID') }} AS FLAG_ID,
    {{ clean_text('CUSTOMER_ID') }} AS CUSTOMER_ID,
    {{ clean_text('TXN_ID') }} AS TXN_ID,
    {{ clean_date('FLAG_DATE') }} AS FLAG_DATE,
    {{ clean_text('FLAG_REASON') }} AS FLAG_REASON,
    {{ clean_lower('OUTCOME') }} AS OUTCOME
FROM {{ source('raw_cross_currency', 'COMPLIANCE_FLAG') }}
