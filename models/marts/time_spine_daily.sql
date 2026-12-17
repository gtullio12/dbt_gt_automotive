{{ config(materialized='table') }}

with days as (
    {{ dbt.date_spine(
        'day',
        "to_date('01/01/1950', 'mm/dd/yyyy')",
        "to_date('01/01/2035', 'mm/dd/yyyy')"
    ) }}
)

select cast(date_day as date) as date_day
from days