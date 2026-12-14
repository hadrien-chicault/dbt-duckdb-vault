{{ config(materialized='view') }}

{{ automate_dv.stage(
    source_model='stg_raw_orders',
    hashed_columns={
        'ORDER_HK': 'ORDER_ID',
        'ORDER_HASHDIFF': {
            'is_hashdiff': true,
            'columns': [
                'CUSTOMER_ID',
                'ORDER_DATE',
                'STATUS'
            ]
        }
    }
) }}