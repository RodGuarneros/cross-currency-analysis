-- Now we need the recidency validity period, and select only those transactions where this residency validity period is 
-- when eefective_to is null it means they are still until now *
SELECT *
FROM {{ ref('stg_address') }}
WHERE ADDRESS_COUNTRY = 'GB'
  AND EFFECTIVE_FROM < '{{ var("reporting_end") }}'
  AND (
      EFFECTIVE_TO > '{{ var("reporting_start") }}'
      OR EFFECTIVE_TO IS NULL
  )

