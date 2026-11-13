-- The last criteria we should apply in this case to consider a transaction under the UK entity 
-- is considering the most important dimention for transactions: Customers, particularly for this case the UK residence during the transaction.
-- before that, I wonder if we have the customer_id as FK in stg_transactions and if this is unique (schema.yml has the test for that so we did it).
-- so lets make a left join on customer_id between customers and transactions


-- Join cross-currency GBP transactions with customer information.
-- LEFT JOIN preserves transactions without a matching customer.

SELECT
    t.*,
    c.CUSTOMER_TYPE,
    c.ONBOARDING_DATE,
    c.RISK_RATING
FROM {{ ref('psg_gbp_equal') }} AS t
LEFT JOIN {{ ref('stg_customer') }} AS c
    ON t.CUSTOMER_ID = c.CUSTOMER_ID
