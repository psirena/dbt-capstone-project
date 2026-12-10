WITH scd_silver_runways AS (
    SELECT * FROM {{ ref('scd_silver_runways') }}
)

SELECT
    *
FROM scd_silver_runways
WHERE
    runway_id = 269408