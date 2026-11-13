-- no more changes this is the result for Q1 answer, we materialize this as table 
-- because we suggest efficency at the time we present the next regulatory report

SELECT DISTINCT t.*
FROM {{ ref('psg_gbp_equal') }} t
INNER JOIN {{ ref('stg_address') }} a
    ON t.CUSTOMER_ID = a.CUSTOMER_ID
WHERE a.ADDRESS_COUNTRY = 'GB'
  AND t.TXN_DATE >= a.EFFECTIVE_FROM
  AND (t.TXN_DATE < a.EFFECTIVE_TO OR a.EFFECTIVE_TO IS NULL)
