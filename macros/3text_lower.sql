
{% macro clean_lower(column) %}
    LOWER({{ clean_text(column) }})
{% endmacro %}
