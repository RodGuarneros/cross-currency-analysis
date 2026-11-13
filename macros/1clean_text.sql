
{% macro clean_text(column) %}
    NULLIF(TRIM({{ column }}::VARCHAR), '')
{% endmacro %}