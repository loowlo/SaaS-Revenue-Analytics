SELECT
    *,
-- add expected value
   round( (Probability / 100.0) * ACV ) AS expected_value,
-- add a custom boolean field
    CASE
        WHEN Stage IN ('Closed Won', 'Closed Lost') THEN TRUE
        ELSE FALSE
    END AS opportunity_closed

FROM {{ source('saas', 'opportunities') }}