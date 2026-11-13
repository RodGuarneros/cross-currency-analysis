-- We are interested in those costumers that have at least one unresolved internal compliance flag

SELECT DISTINCT
    t.CUSTOMER_ID
FROM {{ ref('psg_uk_residency_test') }} t
INNER JOIN {{ ref('psg_unresolved_flags') }} f
    ON t.CUSTOMER_ID = f.CUSTOMER_ID
