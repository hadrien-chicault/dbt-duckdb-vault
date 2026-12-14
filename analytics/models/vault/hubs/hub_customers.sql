{{ config(materialized='table') }}

{{ automate_dv.hub(
    source_model='stg_customers_hashed',
    src_pk='CUSTOMER_HK',
    src_nk='CUSTOMER_ID',
    src_ldts='LOAD_DATETIME',
    src_source='RECORD_SOURCE'
) }}