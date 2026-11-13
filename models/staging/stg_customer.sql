-- this is really importan we need to be careful with the qualitu of the customers


SELECT
    {{ clean_text('CUSTOMER_ID') }} AS CUSTOMER_ID,
    {{ clean_lower('CUSTOMER_TYPE') }} AS CUSTOMER_TYPE,
    {{ clean_date('ONBOARDING_DATE') }} AS ONBOARDING_DATE,
    {{ clean_lower('RISK_RATING') }} AS RISK_RATING
FROM {{ source('raw_cross_currency', 'CUSTOMERS') }}
