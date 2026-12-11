SELECT
    *
FROM {{ ref('silver_airports') }}
WHERE
    NOT(
        airport_lat BETWEEN -90 AND 90 AND
        airport_long BETWEEN -180 AND 180
    )
LIMIT 10