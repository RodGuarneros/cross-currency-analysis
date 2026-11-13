-- we need dates format not varchar

{% macro clean_date(column) %}
    TRY_TO_DATE({{ column }}::VARCHAR)
{% endmacro %}
