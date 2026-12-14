
{% macro duckdb__hash_alg_md5() -%}
    {% do return("FROM_HEX(MD5([HASH_STRING_PLACEHOLDER]))") %}
{%- endmacro %}
