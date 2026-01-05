-- 01_setup_database.sql
-- Purpose: Setup Database, Schema, Stage, and File Format for DVD Rental
-- Source: PostgreSQL DVD Rental Sample Database (https://github.com/ajgreyling/dvdrental)
--
-- PostgreSQL Compatibility Notes:
-- - Data exported using PostgreSQL COPY format (tab-delimited)
-- - Timestamps are "without time zone" → Snowflake TIMESTAMP_NTZ
-- - NULL values exported as empty strings or \N
-- - Boolean values: 't'/'f' or 'true'/'false'
-- - Arrays serialized as {item1,item2} format
-- - BYTEA binary data encoded as hex string

USE ROLE SYSADMIN;

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS DVDRENTAL;
USE DATABASE DVDRENTAL;

-- 2. Create Schema
CREATE SCHEMA IF NOT EXISTS PUBLIC;
USE SCHEMA PUBLIC;

-- 3. Create File Format for PostgreSQL COPY format
-- Tab-delimited, no headers, PostgreSQL NULL handling
CREATE OR REPLACE FILE FORMAT CSV_TAB
    TYPE = 'CSV'
    FIELD_DELIMITER = '\t'
    SKIP_HEADER = 0
    NULL_IF = ('NULL', 'null', '', '\\N')
    EMPTY_FIELD_AS_NULL = TRUE
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    ENCODING = 'UTF8';

-- 4. Create Stage
CREATE OR REPLACE STAGE DVDRENTAL_STAGE
    FILE_FORMAT = CSV_TAB;
