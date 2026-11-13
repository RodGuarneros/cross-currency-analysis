-- the first question is: Which transactions bite the period of interest
-- From 2025-04-01 to 2026. This reduce the universe without losting information


WITH reporting_period AS (

    SELECT *
    FROM {{ ref('stg_transactions') }}

    WHERE TXN_DATE >= '{{ var('reporting_start') }}'
      AND TXN_DATE < '{{ var('reporting_end') }}'

)

SELECT *
FROM reporting_period
