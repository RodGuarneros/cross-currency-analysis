-- The last criteria we should apply in this case to consider a transaction under the UK entity 
-- is considering the most important dimention for transactions: Customers, particularly for this case the UK residence during the transaction.
-- before that, I wonder if we have the customer_id as FK in stg_transactions and if this is unique (schema.yml has the test for that so we did it).
-- so lets make a left join on customer_id between customers and transactions


-- Join cross-currency GBP transactions with customer information.
-- LEFT JOIN preserves transactions without a matching customer. THe analysis object is the transaction so
-- we are in the right path if we have several transactions allocated to those customers that have residency in the regulatory period.


SELECT DISTINCT t.*
FROM {{ ref('psg_gbp_equal') }} t
INNER JOIN {{ ref('stg_address') }} a
    ON t.CUSTOMER_ID = a.CUSTOMER_ID
WHERE a.ADDRESS_COUNTRY = 'GB'
  AND t.TXN_DATE >= a.EFFECTIVE_FROM
  AND (t.TXN_DATE < a.EFFECTIVE_TO OR a.EFFECTIVE_TO IS NULL)
