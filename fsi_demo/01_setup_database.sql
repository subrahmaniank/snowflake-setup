-- 01_setup_database.sql
-- Purpose: Setup Database, Schema, Stage, and File Format for FSI Demo
-- Source: Financial Services Industry Demo Database
--
-- PostgreSQL Compatibility Notes:
-- - SERIAL → Snowflake uses NUMBER with AUTOINCREMENT or sequences
-- - TEXT → VARCHAR
-- - REAL → FLOAT
-- - INTEGER → NUMBER(38,0)
-- - DATE → DATE
-- - REFERENCES (FK) → Not enforced in Snowflake, documented in comments

USE ROLE SYSADMIN;

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS FSI_DEMO;
USE DATABASE FSI_DEMO;

-- 2. Create Schema
CREATE SCHEMA IF NOT EXISTS PUBLIC;
USE SCHEMA PUBLIC;

-- 3. Create File Format for CSV data
CREATE OR REPLACE FILE FORMAT CSV_FORMAT
    TYPE = 'CSV'
    FIELD_DELIMITER = ','
    SKIP_HEADER = 1
    NULL_IF = ('NULL', 'null', '', '\\N')
    EMPTY_FIELD_AS_NULL = TRUE
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    ENCODING = 'UTF8';

-- 4. Create Stage
CREATE OR REPLACE STAGE FSI_DEMO_STAGE
    FILE_FORMAT = CSV_FORMAT;
