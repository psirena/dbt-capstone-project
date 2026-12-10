{{
    config(
        materialized = 'incremental',
        on_schema_change = 'fail',
        event_time = "loaded_at"
    )
}}

WITH src_airport_comments AS (
    SELECT * FROM {{ ref('src_airport_comments') }}
)

SELECT
    comment_id,
    airport_ident,
    comment_timestamp,
    COALESCE(member_nickname, '__UNKNOWN__') AS member_nickname,
    comment_subject,
    comment_body,
    current_timestamp() AS loaded_at
FROM src_airport_comments
WHERE
    comment_body != '' -- Also filters out null comments

{% if is_incremental() %}
    AND comment_id > (select max(comment_id) from {{ this }})
{% endif %}