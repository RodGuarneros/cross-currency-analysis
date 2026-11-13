-- only select the pending_review or escaled and avoid closed_no_action
SELECT *
FROM {{ ref('stg_compliance_flag') }}
WHERE OUTCOME IN ('pending_review', 'escalated')
