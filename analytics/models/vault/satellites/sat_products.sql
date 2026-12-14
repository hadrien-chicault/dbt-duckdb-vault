{{ config(materialized='table') }}

{{ automate_dv.sat(
    source_model='stg_products_hashed',
    src_pk='PRODUCT_HK',
    src_hashdiff='PRODUCT_HASHDIFF',
    src_payload=[
        'PRODUCT_NAME',
        'PRICE'
    ],
    src_eff='LOAD_DATETIME',
    src_ldts='LOAD_DATETIME',
    src_source='RECORD_SOURCE'
) }}
