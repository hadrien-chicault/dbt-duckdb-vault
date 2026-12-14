{{ config(materialized='table') }}

{{ automate_dv.hub(
    source_model='stg_products_hashed',
    src_pk='PRODUCT_HK',
    src_nk='PRODUCT_ID',
    src_ldts='LOAD_DATETIME',
    src_source='RECORD_SOURCE'
) }}