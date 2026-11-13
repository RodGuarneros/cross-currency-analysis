

SELECT
    COUNT(*) AS CUSTOMERS_WITH_UNRESOLVED_FLAGS
FROM {{ ref('psg_Q2_intersection') }}
