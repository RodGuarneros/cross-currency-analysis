-- it take customers with transactions unde the regulatory entity
-- matches with unresolved compliance flags based on Customer_ID


SELECT DISTINCT
    t.CUSTOMER_ID
FROM {{ ref('psg_uk_residency_test') }} t
INNER JOIN {{ ref('psg_unresolved_flags') }} f
    ON t.CUSTOMER_ID = f.CUSTOMER_ID
