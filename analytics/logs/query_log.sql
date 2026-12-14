-- created_at: 2026-12-14T18:36:25.701282+00:00
-- finished_at: 2026-12-14T18:36:25.705296500+00:00
-- elapsed: 4ms
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: list_relations_in_parallel
SELECT table_catalog, table_schema, table_name, table_type FROM information_schema.tables WHERE table_schema = 'vault' AND lower(table_catalog) = lower('dev');

-- created_at: 2026-12-14T18:36:25.967566800+00:00
-- finished_at: 2026-12-14T18:36:25.981643300+00:00
-- elapsed: 14ms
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

-- created_at: 2026-12-14T18:36:25.969479200+00:00
-- finished_at: 2026-12-14T18:36:25.981925900+00:00
-- elapsed: 12ms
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

-- created_at: 2026-12-14T18:36:25.967588300+00:00
-- finished_at: 2026-12-14T18:36:25.987559900+00:00
-- elapsed: 19ms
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

-- created_at: 2026-12-14T18:36:25.967563700+00:00
-- finished_at: 2026-12-14T18:36:25.988374500+00:00
-- elapsed: 20ms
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

