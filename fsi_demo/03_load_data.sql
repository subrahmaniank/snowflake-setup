-- 03_load_data.sql
-- Purpose: Load data from CSV files into Snowflake tables
-- Prerequisites: 
--   1. Run 01_setup_database.sql to create database, schema, stage, and file format
--   2. Upload CSV files to the stage using: PUT file://<path_to_files>/*.csv @FSI_DEMO_STAGE;

USE DATABASE FSI_DEMO;
USE SCHEMA PUBLIC;

-- Load Data
-- Tables loaded in order to respect referential integrity

-- 1. Load reference/lookup tables (no dependencies)
COPY INTO Asset_Info (Ticker, Cusip, Scrip_Name)
    FROM (SELECT $1, $2, $3 FROM @FSI_DEMO_STAGE/asset_info.csv)
    FILE_FORMAT = (FORMAT_NAME = CSV_FORMAT)
    ON_ERROR = CONTINUE;

COPY INTO generated_name_info 
    FROM @FSI_DEMO_STAGE/generated_name_info.csv 
    FILE_FORMAT = (FORMAT_NAME = CSV_FORMAT)
    ON_ERROR = CONTINUE;

-- 2. Load account data
COPY INTO account_info (account_name, account_start_date, account_end_date, account_status, primary_owner_tax_id)
    FROM (SELECT $1, $2, $3, $4, $5 FROM @FSI_DEMO_STAGE/account_info.csv)
    FILE_FORMAT = (FORMAT_NAME = CSV_FORMAT)
    ON_ERROR = CONTINUE;

-- 3. Load pricing data (depends on Asset_Info)
COPY INTO Pricing_Info (Asset_Info_ID, Pricing_Date, Last_Traded_Price, Volume, Open_Price, High_Price, Low_Price)
    FROM (SELECT $1, $2, $3, $4, $5, $6, $7 FROM @FSI_DEMO_STAGE/pricing_info.csv)
    FILE_FORMAT = (FORMAT_NAME = CSV_FORMAT)
    ON_ERROR = CONTINUE;

COPY INTO Historical_Pricing_Info 
    FROM @FSI_DEMO_STAGE/historic_pricing_info.csv 
    FILE_FORMAT = (FORMAT_NAME = CSV_FORMAT)
    ON_ERROR = CONTINUE;

-- 4. Load portfolio data (depends on account_info)
COPY INTO portfolio (portfolio_name, account_id)
    FROM (SELECT $1, $2 FROM @FSI_DEMO_STAGE/portfolio.csv)
    FILE_FORMAT = (FORMAT_NAME = CSV_FORMAT)
    ON_ERROR = CONTINUE;

-- 5. Load portfolio asset mapping (depends on portfolio and Asset_Info)
COPY INTO portfolio_asset_map (portfolio_id, asset_info_id)
    FROM (SELECT $1, $2 FROM @FSI_DEMO_STAGE/portfolio_asset_map.csv)
    FILE_FORMAT = (FORMAT_NAME = CSV_FORMAT)
    ON_ERROR = CONTINUE;

-- 6. Load transaction data (depends on portfolio_asset_map)
COPY INTO transaction_info (portfolio_asset_map_id, transaction_date, quantity, transaction_price, transaction_fee, transaction_tax, settlement_date, transaction_description, performed_by_user, transaction_status)
    FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10 FROM @FSI_DEMO_STAGE/transaction_info.csv)
    FILE_FORMAT = (FORMAT_NAME = CSV_FORMAT)
    ON_ERROR = CONTINUE;


UPDATE transaction_info
SET
    quantity = qty,
    transaction_price = qty * transaction_price,
    transaction_fee = (qty * transaction_price) * 0.3,
    transaction_tax = (qty * transaction_price) * 0.1
FROM (
    SELECT
        transaction_info_id,
        TO_NUMBER(
            SUBSTR(
                UNIFORM(1000, 9999, RANDOM())::STRING,
                1,
                4
            )
        ) AS qty
    FROM transaction_info
) q
WHERE transaction_info.transaction_info_id = q.transaction_info_id;


commit;