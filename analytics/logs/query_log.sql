-- created_at: 2026-12-14T20:09:55.845931900+00:00
-- finished_at: 2026-12-14T20:09:55.849721200+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: list_relations_in_parallel
SELECT table_catalog, table_schema, table_name, table_type FROM information_schema.tables WHERE table_schema = 'vault' AND lower(table_catalog) = lower('dev');

-- created_at: 2026-12-14T20:09:56.234204300+00:00
-- finished_at: 2026-12-14T20:09:56.245976100+00:00
-- elapsed: 11ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.analytics.stg_orders_customers_hashed
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "vault", "target_name": "dev"} */

    
      select
          column_name,
          data_type,
          character_maximum_length,
          numeric_precision,
          numeric_scale

      from system.information_schema.columns
      where table_name = 'stg_orders_hashed'
      
      and lower(table_schema) = 'staging'
      
      
      and lower(table_catalog) = 'dev'
      
      order by ordinal_position

    
  ;

-- created_at: 2026-12-14T20:09:56.262533700+00:00
-- finished_at: 2026-12-14T20:09:56.265280300+00:00
-- elapsed: 2ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.analytics.stg_products_hashed
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "vault", "target_name": "dev"} */

    
      select
          column_name,
          data_type,
          character_maximum_length,
          numeric_precision,
          numeric_scale

      from system.information_schema.columns
      where table_name = 'stg_raw_products'
      
      and lower(table_schema) = 'staging'
      
      
      and lower(table_catalog) = 'dev'
      
      order by ordinal_position

    
  ;

-- created_at: 2026-12-14T20:09:56.283430700+00:00
-- finished_at: 2026-12-14T20:09:56.286364800+00:00
-- elapsed: 2ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.analytics.stg_orders_hashed
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "vault", "target_name": "dev"} */

    
      select
          column_name,
          data_type,
          character_maximum_length,
          numeric_precision,
          numeric_scale

      from system.information_schema.columns
      where table_name = 'stg_raw_orders'
      
      and lower(table_schema) = 'staging'
      
      
      and lower(table_catalog) = 'dev'
      
      order by ordinal_position

    
  ;

-- created_at: 2026-12-14T20:09:56.308643+00:00
-- finished_at: 2026-12-14T20:09:56.311357300+00:00
-- elapsed: 2ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.analytics.stg_customers_hashed
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "vault", "target_name": "dev"} */

    
      select
          column_name,
          data_type,
          character_maximum_length,
          numeric_precision,
          numeric_scale

      from system.information_schema.columns
      where table_name = 'stg_raw_customers'
      
      and lower(table_schema) = 'staging'
      
      
      and lower(table_catalog) = 'dev'
      
      order by ordinal_position

    
  ;

