{{ config(materialized='incremental', unique_key = 'HOST_ID') }}

SELECT 
    HOST_ID,
    REPLACE (HOST_NAME, ' ', '_') as HOST_NAME,
    HOST_SINCE AS HOST_SINCE,
    IS_SUPERHOST AS IS_SUPERHOST,
    RESPONSE_RATE AS RESPONSE_RATE,
    CASE 
        WHEN RESPONSE_RATE < 95 THEN 'Ver Good'
        WHEN RESPONSE_RATE < 80 THEN 'good'
        WHEN RESPONSE_RATE < 60 THEN 'fair'

    ELSE 'Poor'
    END AS RESPONSE_RATE_QUALITY,   
    CREATED_AT AS CREATED_AT
from
    {{ ref('bronze_hosts') }}