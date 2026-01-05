-- 01_setup_database.sql
-- Purpose: Setup Database, Schemas, Stage, and File Format for AdventureWorks OLTP

USE ROLE SYSADMIN;

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS ADVENTUREWORKS_OLTP;
USE DATABASE ADVENTUREWORKS_OLTP;

-- 2. Create Schemas (matching original SQL Server schemas)
CREATE SCHEMA IF NOT EXISTS PUBLIC;
CREATE SCHEMA IF NOT EXISTS HUMANRESOURCES;
CREATE SCHEMA IF NOT EXISTS PERSON;
CREATE SCHEMA IF NOT EXISTS PRODUCTION;
CREATE SCHEMA IF NOT EXISTS PURCHASING;
CREATE SCHEMA IF NOT EXISTS SALES;

-- 3. Create File Formats in PUBLIC schema
USE SCHEMA PUBLIC;

-- Format 1: Tab-delimited files (most tables)
CREATE OR REPLACE FILE FORMAT PUBLIC.CSV_TAB
    TYPE = 'CSV'
    FIELD_DELIMITER = '\t'
    SKIP_HEADER = 0
    NULL_IF = ('NULL', 'null', '')
    EMPTY_FIELD_AS_NULL = TRUE
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    ENCODING = 'UTF8';

-- Format 2: Pipe-delimited files with special delimiters (+| field, &| record)
-- Used for Person schema and some other tables
CREATE OR REPLACE FILE FORMAT PUBLIC.CSV_PIPE_SPECIAL
    TYPE = 'CSV'
    FIELD_DELIMITER = '+|'
    RECORD_DELIMITER = '&|'
    SKIP_HEADER = 0
    NULL_IF = ('NULL', 'null', '')
    EMPTY_FIELD_AS_NULL = TRUE
    ENCODING = 'UTF8';

-- 4. Create Stage in PUBLIC schema
-- This stage will hold the CSV files
-- Upload files using SnowSQL: PUT file://<path_to_files>/*.csv @ADVENTUREWORKS_OLTP.PUBLIC.ADVENTUREWORKS_OLTP_STAGE;
CREATE OR REPLACE STAGE PUBLIC.ADVENTUREWORKS_OLTP_STAGE
    FILE_FORMAT = PUBLIC.CSV_TAB;

