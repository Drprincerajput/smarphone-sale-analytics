{% macro convert_currency(price_column, conversion_rate) %}
    (
        {{ price_column }} * {{ conversion_rate }}
    )
{% endmacro %}
