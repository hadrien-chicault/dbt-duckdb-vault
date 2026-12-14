# 🏛️ Data Vault 2.0 with dbt, DuckDB and AutomateDV

![dbt](https://img.shields.io/badge/dbt-2.0.19-orange)
![DuckDB](https://img.shields.io/badge/DuckDB-2.0.1-yellow)
![Python](https://img.shields.io/badge/Python-uv-blue)
![Architecture](https://img.shields.io/badge/Architecture-Data%20Vault%202.0-purple)

**A hands-on project to learn and implement a Data Vault 2.0
architecture using dbt, DuckDB and AutomateDV.**

The project starts with CSV files representing an ERP system. The data
is prepared in a staging layer and progressively loaded into a
historized and documented Data Vault.

> **Current scope:** staging models, Customers/Products/Orders Hubs,
> Customers/Products Satellites, and the Order--Customer Link. Items
> listed as future work in the roadmap have not been implemented yet.

------------------------------------------------------------------------

## Table of Contents

-   [Objectives](#-objectives)
-   [Architecture](#-architecture)
-   [Technology Stack](#-technology-stack)
-   [Repository Structure](#-repository-structure)
-   [Current Data Model](#-current-data-model)
-   [Data Vault Concepts](#-data-vault-concepts)
-   [Installation](#-installation)
-   [Running the Project](#-running-the-project)
-   [Documentation and DAG
    Visualization](#-documentation-and-dag-visualization)
-   [DuckDB Compatibility](#-duckdb-compatibility)
-   [Roadmap](#-roadmap)

## 🎯 Objectives

This project is a practical learning environment to:

-   understand the core building blocks of Data Vault 2.0;
-   build SQL transformations with dbt;
-   use AutomateDV to generate Hubs, Links and Satellites;
-   calculate and reuse Hash Keys and Hashdiffs;
-   track changes to descriptive attributes over time;
-   test and document dbt models;
-   visualize dbt dependencies and the different architecture layers.

## 🏗️ Architecture

The data pipeline is organized into distinct layers:

``` mermaid
flowchart TB
    A["ERP CSV files"] --> B["dbt Sources"]
    B --> C["Staging<br/>Cleaning and standardization"]
    C --> D["Hashed staging<br/>Hash Keys and Hashdiffs"]
    D --> E["Data Vault"]
    E --> F["Hubs"]
    E --> G["Links"]
    E --> H["Satellites"]
    F --> I["Business Vault / Data Marts<br/>(planned)"]
    G --> I
    H --> I
```

  -----------------------------------------------------------------------
  Layer                               Responsibility
  ----------------------------------- -----------------------------------
  Sources / Raw                       Expose ERP CSV files to the dbt
                                      project

  Staging                             Clean, cast and standardize source
                                      data

  Hashed staging                      Calculate Hash Keys and Hashdiffs

  Hubs                                Store business keys and their
                                      identity

  Links                               Store relationships between
                                      business entities

  Satellites                          Preserve the history of descriptive
                                      attributes

  Business Vault / Data Marts         Enrich and expose data for business
                                      use cases --- planned
  -----------------------------------------------------------------------

## 🧰 Technology Stack

  Technology   Purpose
  ------------ ---------------------------------------------------------------
  Python       Script execution environment
  uv           Python environment and dependency management
  dbt          SQL transformations, orchestration, testing and documentation
  dbt-duckdb   dbt adapter for DuckDB
  DuckDB       Embedded analytical database engine
  AutomateDV   Macros for generating Data Vault structures
  Git          Source control
  Mermaid      Diagrams embedded in documentation

## 📁 Repository Structure

The repository has two main directories: `analytics/`, which directly
contains the dbt project, and `data/`, which contains the ERP source
files.

``` text
dbt-duckdb-vault/
├── analytics/                   # dbt project root
│   ├── dbt_project.yml
│   ├── packages.yml
│   ├── models/
│   │   ├── staging/
│   │   │   ├── sources.yml
│   │   │   ├── schema.yml
│   │   │   ├── stg_raw_customers.sql
│   │   │   ├── stg_raw_products.sql
│   │   │   ├── stg_raw_orders.sql
│   │   │   ├── stg_raw_order_items.sql
│   │   │   ├── stg_customers_hashed.sql
│   │   │   ├── stg_products_hashed.sql
│   │   │   ├── stg_orders_hashed.sql
│   │   │   └── stg_orders_customers_hashed.sql
│   │   └── vault/
│   │       ├── hubs/
│   │       │   ├── hub_customers.sql
│   │       │   ├── hub_products.sql
│   │       │   ├── hub_orders.sql
│   │       │   └── schema.yml
│   │       ├── links/
│   │       │   ├── link_order_customer.sql
│   │       │   └── schema.yml
│   │       └── satellites/
│   │           ├── sat_customers.sql
│   │           ├── sat_products.sql
│   │           └── schema.yml
│   ├── macros/
│   │   └── automate_dv/
│   │       ├── duckdb_hashes.sql
│   │       └── duckdb_types.sql
│   └── scripts/
│       └── generate_dv_dag.py
│
└── data/
    └── erp/
        ├── raw_customers.csv
        ├── raw_products.csv
        ├── raw_orders.csv
        └── raw_order_items.csv
```

Local DuckDB files (`data/dev.duckdb`, `data/prod.duckdb`) and dbt
artifacts (`analytics/target/`) are generated locally. They should
generally not be committed to Git.

## 🗃️ Current Data Model

The sample ERP data covers four business domains:

  Source file             Contents
  ----------------------- ------------------
  `raw_customers.csv`     Customers
  `raw_products.csv`      Products
  `raw_orders.csv`        Orders
  `raw_order_items.csv`   Order line items

### Implemented Data Vault objects

  Type        Object                  Business key or relationship
  ----------- ----------------------- ----------------------------------
  Hub         `hub_customers`         `CUSTOMER_ID`
  Hub         `hub_products`          `PRODUCT_ID`
  Hub         `hub_orders`            `ORDER_ID`
  Link        `link_order_customer`   `CUSTOMER_HK` ↔ `ORDER_HK`
  Satellite   `sat_customers`         `CUSTOMER_NAME`, `EMAIL`, `CITY`
  Satellite   `sat_products`          `PRODUCT_NAME`, `PRICE`

The `raw_order_items` source is available in staging. Its Data Vault
representation is a future extension of the project.

## 🧠 Data Vault Concepts

### Hash Keys

Hash Keys are calculated from business keys.

``` sql
CUSTOMER_HK = HASH(CUSTOMER_ID)
```

The same business key produces the same Hash Key. This provides a stable
identifier that can be reused across Data Vault objects.

### Hashdiffs

Hashdiffs are calculated from descriptive attributes.

``` sql
CUSTOMER_HASHDIFF = HASH(
    CUSTOMER_NAME,
    EMAIL,
    CITY
)
```

When one or more descriptive attributes change, the Hashdiff changes.
The Satellite can then record a new version of the entity's descriptive
data.

### Hubs

Example using AutomateDV:

``` sql
{{ automate_dv.hub(
    source_model='stg_customers_hashed',
    src_pk='CUSTOMER_HK',
    src_nk='CUSTOMER_ID',
    src_ldts='LOAD_DATETIME',
    src_source='RECORD_SOURCE'
) }}
```

A Hub stores the business key, its generated Hash Key, the load
timestamp and the record source.

### Satellites

Example using AutomateDV:

``` sql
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
```

A Satellite stores descriptive attributes and their history. In this
learning project, `LOAD_DATETIME` is used for both effective time and
load time because the source data does not currently provide a separate
business-effective timestamp.

### Links

Example using AutomateDV:

``` sql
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
```

The Link represents the relationship between an order and its customer.
Its foreign Hash Keys are calculated in the hashed staging model using
the same key logic as the corresponding Hubs.

## 🚀 Installation

### Prerequisites

-   Git
-   Python
-   uv
-   dbt with the dbt-duckdb adapter
-   DuckDB
-   AutomateDV

### Clone the repository

``` bash
git clone <REPOSITORY_URL>
cd dbt-duckdb-vault/analytics
```

### Set up the Python environment

If the repository contains a `pyproject.toml` and `uv.lock`:

``` bash
uv sync
```

### Install dbt packages

``` bash
dbt deps
```

### Check the dbt connection

``` bash
dbt debug
```

The dbt profile used by this project is `vault`, with the `dev` target.
The configured DuckDB database path is `../data/dev.duckdb`.

## ▶️ Running the Project

Run the following commands from the `analytics/` directory, using Git
Bash.

### Run staging models

``` bash
dbt run --select staging
```

### Run Vault models

``` bash
dbt run --select vault
```

### Run all models

``` bash
dbt run
```

### Run tests

``` bash
dbt test
```

### Build models and run tests

``` bash
dbt build
```

### Run a specific model

``` bash
dbt run --select stg_customers_hashed
```

### Full refresh

``` bash
dbt run --full-refresh
```

> `--full-refresh` rebuilds incremental models. It is not required for
> every run.

## 📖 Documentation and DAG Visualization

### dbt documentation

Generate the documentation artifacts:

``` bash
dbt docs generate
```

Start the local documentation server:

``` bash
dbt docs serve
```

The dbt documentation includes:

-   models and sources;
-   column descriptions;
-   tests;
-   model dependencies and the dbt DAG.

### Custom Data Vault DAG

The project also includes a Python script that generates a dedicated
architecture diagram from dbt's `target/manifest.json`.

From the `analytics/` directory:

``` bash
dbt docs generate
uv run python scripts/generate_dv_dag.py
```

Open the generated HTML file in Windows from Git Bash:

``` bash
start target/data_vault_dag.html
```

The custom diagram groups models into architecture layers:

-   Sources / Raw
-   Staging
-   Hubs
-   Links
-   Satellites
-   Marts
-   Other models

The diagram is generated from dbt dependency metadata. Mermaid is loaded
from a CDN, so the browser needs an internet connection to render it.

## 🦆 DuckDB Compatibility

Some AutomateDV SQL defaults need adaptation for DuckDB. This project
contains two project-level macro overrides; the installed package itself
is not modified.

### MD5 hash output

File: `macros/automate_dv/duckdb_hashes.sql`

``` sql
{% macro duckdb__hash_alg_md5() -%}
    {% do return("FROM_HEX(MD5([HASH_STRING_PLACEHOLDER]))") %}
{%- endmacro %}
```

DuckDB's `MD5()` returns a hexadecimal string. `FROM_HEX()` converts
that value into a binary `BLOB`.

### Binary data type

File: `macros/automate_dv/duckdb_types.sql`

``` sql
{% macro duckdb__type_binary(for_dbt_compare=false) -%}
    BLOB
{%- endmacro %}
```

DuckDB uses `BLOB` for the binary Hash Keys and Hashdiffs generated by
this project.

These are project-specific adapter overrides. They do not imply that
every AutomateDV feature is officially supported by DuckDB;
compatibility should be validated against the versions and macros used
by the project.

## 🛣️ Roadmap

### Completed

-   [x] Set up the Python environment with uv.
-   [x] Configure dbt and DuckDB.
-   [x] Install AutomateDV.
-   [x] Declare ERP source files.
-   [x] Build staging models.
-   [x] Generate Hash Keys and Hashdiffs.
-   [x] Create Customers, Products and Orders Hubs.
-   [x] Create Customers and Products Satellites.
-   [x] Create the Order--Customer Link.
-   [x] Add dbt tests and documentation.
-   [x] Add DuckDB-specific binary type and hashing overrides.

### Planned

-   [ ] Design the Data Vault representation of order items.
-   [ ] Add the required Links between Orders, Products and Order Items.
-   [ ] Add further Satellites where required by the source data.
-   [ ] Handle source deletions and additional business change
    scenarios.
-   [ ] Implement Point-in-Time (PIT) tables.
-   [ ] Implement Bridge tables.
-   [ ] Build the Business Vault layer.
-   [ ] Build business-facing Data Marts.
-   [ ] Automate and schedule data loads.
-   [ ] Add advanced integrity and regression tests.

------------------------------------------------------------------------

## 💡 Project Philosophy

This project takes a progressive, hands-on approach to Data Vault 2.0.

The goal is not simply to create database tables, but to understand:

-   why business keys are separated from descriptive attributes;
-   why historical changes must be preserved;
-   how Hash Keys and Hashdiffs support integration and change
    detection;
-   why relationships are modeled separately from entities;
-   how dbt helps build, test and document an analytical platform;
-   how adapter-specific SQL can be used to tailor a package to a
    database engine.

**Data Vault is treated as a historized data integration architecture,
not just as a collection of SQL tables.**

------------------------------------------------------------------------

*Personal learning project --- Data Engineering · Data Warehousing ·
Data Vault 2.0*
