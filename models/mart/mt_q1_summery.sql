-- summary for the answer
SELECT
    'GB' AS RESIDENCY,
    COUNT(*) AS TOTAL_TRANSACTIONS,
    COUNT(DISTINCT TXN_ID) AS UNIQUE_TRANSACTIONS,
    SUM(AMOUNT_GBP) AS TOTAL_VOLUME_GBP
FROM {{ref('psg_uk_residency_test')}}
