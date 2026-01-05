-- 02_create_tables.sql
-- Purpose: Create tables for FSI Demo database
-- Source: Financial Services Industry Demo Database
-- Converted from PostgreSQL to Snowflake SQL
--
-- PostgreSQL to Snowflake Type Mappings:
--   SERIAL PRIMARY KEY   → NUMBER(38,0) with AUTOINCREMENT
--   TEXT                 → VARCHAR
--   REAL                 → FLOAT
--   INTEGER              → NUMBER(38,0)
--   DATE                 → DATE
--   REFERENCES           → Documented in comments (not enforced in Snowflake)

USE DATABASE FSI_DEMO;
USE SCHEMA PUBLIC;

-- =============================================
-- Asset Reference Tables
-- =============================================

-- 1. Asset_Info
-- Stores basic asset information including ticker, CUSIP, and security name
-- PostgreSQL: Asset_Info_ID SERIAL PRIMARY KEY, Ticker TEXT, Cusip TEXT, Scrip_Name TEXT
CREATE OR REPLACE TABLE Asset_Info (
    Asset_Info_ID NUMBER(38,0) AUTOINCREMENT PRIMARY KEY,
    Ticker VARCHAR NOT NULL,
    Cusip VARCHAR NOT NULL,
    Scrip_Name VARCHAR NOT NULL
);

-- =============================================
-- Pricing Tables
-- =============================================

-- 2. Pricing_Info
-- Current pricing information for assets
-- PostgreSQL: Pricing_Info_ID SERIAL, Asset_Info_ID INTEGER REFERENCES Asset_Info
CREATE OR REPLACE TABLE Pricing_Info (
    Pricing_Info_ID NUMBER(38,0) AUTOINCREMENT PRIMARY KEY,
    Asset_Info_ID NUMBER(38,0),           -- References Asset_Info(Asset_Info_ID)
    Pricing_Date VARCHAR NOT NULL,
    Last_Traded_Price FLOAT NOT NULL,
    Volume FLOAT,
    Open_Price FLOAT,
    High_Price FLOAT,
    Low_Price FLOAT
);

-- 3. Historical_Pricing_Info
-- Historical pricing data with denormalized asset information
-- PostgreSQL: Pricing_Date DATE, Last_Traded_Price REAL, Volume INTEGER, etc.
CREATE OR REPLACE TABLE Historical_Pricing_Info (
    Pricing_Date DATE NOT NULL,
    Last_Traded_Price FLOAT NOT NULL,
    Volume NUMBER(38,0),
    Open FLOAT,
    High FLOAT,
    Low FLOAT,
    Ticker VARCHAR,
    Cusip VARCHAR,
    Scrip_Name VARCHAR
);

-- =============================================
-- Account Tables
-- =============================================

-- 4. account_info
-- Customer account information
-- PostgreSQL: account_id SERIAL PRIMARY KEY, account_name TEXT, etc.
CREATE OR REPLACE TABLE account_info (
    account_id NUMBER(38,0) AUTOINCREMENT PRIMARY KEY,
    account_name VARCHAR,
    account_start_date DATE,
    account_end_date DATE,
    account_status VARCHAR,
    primary_owner_tax_id VARCHAR
);

-- =============================================
-- Portfolio Tables
-- =============================================

-- 5. portfolio
-- Portfolio information linked to accounts
-- PostgreSQL: portfolio_id SERIAL, account_id INTEGER REFERENCES account_info
CREATE OR REPLACE TABLE portfolio (
    portfolio_id NUMBER(38,0) AUTOINCREMENT PRIMARY KEY,
    portfolio_name VARCHAR,
    account_id NUMBER(38,0)               -- References account_info(account_id)
);

-- 6. portfolio_asset_map
-- Mapping table linking portfolios to assets
-- PostgreSQL: portfolio_asset_map_id SERIAL, portfolio_id REFERENCES portfolio, asset_info_id REFERENCES asset_info
CREATE OR REPLACE TABLE portfolio_asset_map (
    portfolio_asset_map_id NUMBER(38,0) AUTOINCREMENT PRIMARY KEY,
    portfolio_id NUMBER(38,0),            -- References portfolio(portfolio_id)
    asset_info_id NUMBER(38,0)            -- References asset_info(asset_info_id)
);

-- =============================================
-- Transaction Tables
-- =============================================

-- 7. transaction_info
-- Transaction records for portfolio assets
-- PostgreSQL: transaction_info_id SERIAL, portfolio_asset_map_id REFERENCES portfolio_asset_map
CREATE OR REPLACE TABLE transaction_info (
    transaction_info_id NUMBER(38,0) AUTOINCREMENT PRIMARY KEY,
    portfolio_asset_map_id NUMBER(38,0),  -- References portfolio_asset_map(portfolio_asset_map_id)
    transaction_date DATE,
    quantity FLOAT,
    transaction_price FLOAT,
    transaction_fee FLOAT,
    transaction_tax FLOAT,
    settlement_date DATE,
    transaction_description VARCHAR,
    performed_by_user VARCHAR,
    transaction_status VARCHAR
);

-- =============================================
-- Reference Data Tables
-- =============================================

-- 8. generated_name_info
-- Generated name data for testing/demo purposes
-- PostgreSQL: first_name TEXT, middle_name TEXT, last_name TEXT, full_name TEXT
CREATE OR REPLACE TABLE generated_name_info (
    first_name VARCHAR,
    middle_name VARCHAR,
    last_name VARCHAR,
    full_name VARCHAR
);

-- =============================================
-- User-Defined Functions
-- =============================================

-- get_random_date
-- Returns a random date within a specified interval
-- Converted from PostgreSQL plpgsql to Snowflake JavaScript UDF
-- Parameters:
--   inter: interval in days (default 7300 = ~20 years)
--   period: 'past', 'future', or 'random' (default 'random')
--   date_data: base date (default current_date)
CREATE OR REPLACE FUNCTION get_random_date(
    inter FLOAT DEFAULT 7300,
    period VARCHAR DEFAULT 'random',
    date_data DATE DEFAULT CURRENT_DATE()
)
RETURNS DATE
LANGUAGE JAVASCRIPT
AS
$$
    var baseDate = new Date(DATE_DATA);
    var intervalDays = INTER;
    var randomOffset;
    
    if (PERIOD === 'past') {
        randomOffset = -Math.random() * intervalDays;
    } else if (PERIOD === 'future') {
        randomOffset = Math.random() * intervalDays;
    } else {
        randomOffset = (Math.random() - 0.5) * 2 * intervalDays;
    }
    
    var resultDate = new Date(baseDate);
    resultDate.setDate(resultDate.getDate() + Math.floor(randomOffset));
    
    return resultDate;
$$;
