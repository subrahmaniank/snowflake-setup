-- 03_load_data.sql
-- Purpose: Load data from CSV files into Snowflake tables
-- Prerequisites: 
--   1. Run 01_setup_database.sql to create database, schema, stage, and file format
--   2. Upload CSV files to the stage using: PUT file://<path_to_files>/*.csv @DVDRENTAL_STAGE;

USE DATABASE DVDRENTAL;
USE SCHEMA PUBLIC;

-- Load Data
-- Tables loaded in order to respect referential integrity

-- 1. Load reference/lookup tables (no dependencies)
COPY INTO actor FROM @DVDRENTAL_STAGE/actor.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);
COPY INTO category FROM @DVDRENTAL_STAGE/category.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);
COPY INTO language FROM @DVDRENTAL_STAGE/language.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);
COPY INTO country FROM @DVDRENTAL_STAGE/country.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);

-- 2. Load geographic hierarchy (country -> city -> address)
COPY INTO city FROM @DVDRENTAL_STAGE/city.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);
COPY INTO address FROM @DVDRENTAL_STAGE/address.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);

-- 3. Load film data (language -> film -> film_actor, film_category)
COPY INTO film FROM @DVDRENTAL_STAGE/film.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);
COPY INTO film_actor FROM @DVDRENTAL_STAGE/film_actor.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);
COPY INTO film_category FROM @DVDRENTAL_STAGE/film_category.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);

-- 4. Load organizational data (address -> staff, store, customer)
COPY INTO staff FROM @DVDRENTAL_STAGE/staff.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);
COPY INTO store FROM @DVDRENTAL_STAGE/store.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);
COPY INTO customer FROM @DVDRENTAL_STAGE/customer.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);

-- 5. Load inventory (film, store -> inventory)
COPY INTO inventory FROM @DVDRENTAL_STAGE/inventory.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);

-- 6. Load transactional data (inventory, customer, staff -> rental -> payment)
COPY INTO rental FROM @DVDRENTAL_STAGE/rental.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);
COPY INTO payment FROM @DVDRENTAL_STAGE/payment.csv FILE_FORMAT = (FORMAT_NAME = CSV_TAB);
