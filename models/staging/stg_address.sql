--- address  need also quality
SELECT
    {{ clean_text('ADDRESS_ID') }} AS ADDRESS_ID,
    {{ clean_text('CUSTOMER_ID') }} AS CUSTOMER_ID,
    {{ clean_upper('ADDRESS_COUNTRY') }} AS ADDRESS_COUNTRY,
    {{ clean_date('EFFECTIVE_FROM') }} AS EFFECTIVE_FROM,
    {{ clean_date('EFFECTIVE_TO') }} AS EFFECTIVE_TO
FROM {{ source('raw_cross_currency', 'CUSTOMER_ADDRESSES') }}
