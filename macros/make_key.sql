{% macro make_key(source_column, id_column) %}
    {{ source_column }} || '-' || cast({{ id_column }} as text)
{% endmacro %}
