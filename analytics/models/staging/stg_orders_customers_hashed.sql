{{ config(materialized='view') }}

{{ automate_dv.stage(
    source_model='stg_orders_hashed',
    hashed_columns={
        'CUSTOMER_HK': 'CUSTOMER_ID',
        'LINK_ORDER_CUSTOMER_HK': [
            'CUSTOMER_ID',
            'ORDER_ID'
        ]
    }
) }}