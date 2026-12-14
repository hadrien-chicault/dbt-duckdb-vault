-- depends_on: {{ ref('hub_customers') }}
-- depends_on: {{ ref('hub_orders') }}

{{ config(materialized='table') }}

{{ automate_dv.link(
    source_model='stg_orders_customers_hashed',
    src_pk='LINK_ORDER_CUSTOMER_HK',
    src_fk=[
        'CUSTOMER_HK',
        'ORDER_HK'
    ],
    src_ldts='LOAD_DATETIME',
    src_source='RECORD_SOURCE'
) }}