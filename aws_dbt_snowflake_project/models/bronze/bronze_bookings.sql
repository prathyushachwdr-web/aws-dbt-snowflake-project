{{ config(materialized='incremental', schema='bronze') }}



SELECT * FROM {{ source('staging', 'bookings') }} 

{% if is_incremental() %}
    where CREATED_AT > (select coalesce(max(CREATED_AT), '1900-01-01') from {{ this }})
{% endif %}