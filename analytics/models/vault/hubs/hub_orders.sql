{{ config(materialized='table') }}

{{ automate_dv.hub(
    source_model='stg_orders_hashed',
    src_pk='ORDER_HK',
    src_nk='ORDER_ID',
    src_ldts='LOAD_DATETIME',
    src_source='RECORD_SOURCE'
) }}