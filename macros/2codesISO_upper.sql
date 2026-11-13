
{% macro clean_upper(column) %}
    UPPER({{ clean_text(column) }})
{% endmacro %}