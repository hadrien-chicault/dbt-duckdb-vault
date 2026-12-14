{{ config(materialized='view') }}

{{ automate_dv.stage(
    source_model='stg_raw_products',
    hashed_columns={
        'PRODUCT_HK': 'PRODUCT_ID',
        'PRODUCT_HASHDIFF': {
            'is_hashdiff': true,
            'columns': [
                'PRODUCT_NAME',
                'PRICE'
            ]
        }
    }
) }}