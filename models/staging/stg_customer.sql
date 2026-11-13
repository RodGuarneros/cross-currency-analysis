-- this is really importan we need to be careful with the qualitu of the customers
select
    {{ clean_text("CUSTOMER_ID") }} as customer_id,
    {{ clean_lower("CUSTOMER_TYPE") }} as customer_type,
    {{ clean_date("ONBOARDING_DATE") }} as onboarding_date,
    {{ clean_lower("RISK_RATING") }} as risk_rating
from {{ source("raw_cross_currency", "CUSTOMERS") }}
