{{ config(materialized='view') }}

{{ automate_dv.stage(
    source_model='stg_raw_customers',
    hashed_columns={
        'CUSTOMER_HK': 'CUSTOMER_ID',
        'CUSTOMER_HASHDIFF': {
            'is_hashdiff': true,
            'columns': [
                'CUSTOMER_NAME',
                'EMAIL',
                'CITY'
            ]
        }
    }
) }}