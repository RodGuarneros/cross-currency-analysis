-- The idea of having pounds -> pounds , they are not considering cross-currency operations
-- the Bank of England stablishes this transactions as Cross-Border operations. So we 
-- filtered those operations.)
-- To consider tht the transaction is on the UK entity we consider that client had an addres registered in UK at the same time of the transaction day.
-- and currency route involved Great Britain Pounds. Because of that we should include this condition in data:

SELECT *
FROM {{ ref('psg_transactions_inside') }}
WHERE SEND_CURRENCY <> RECEIVE_CURRENCY
AND (
    SEND_CURRENCY = 'GBP'
    OR RECEIVE_CURRENCY = 'GBP'
)
