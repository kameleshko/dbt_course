{{
  config(
    materialized = 'table'
    )
}}
SELECT airport_code,
       airport_name,
       city,
       coordinates,
       timezone
from
{{ source('demo_src', 'airports_data') }}