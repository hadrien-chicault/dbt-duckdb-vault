
{{ config(materialized='table') }}

{{ automate_dv.sat(
    source_model='stg_customers_hashed',
    src_pk='CUSTOMER_HK',
    src_hashdiff='CUSTOMER_HASHDIFF',
    src_payload=[
        'CUSTOMER_NAME',
        'EMAIL',
        'CITY'
    ],
    src_eff='LOAD_DATETIME',
    src_ldts='LOAD_DATETIME',
    src_source='RECORD_SOURCE'
) }}
