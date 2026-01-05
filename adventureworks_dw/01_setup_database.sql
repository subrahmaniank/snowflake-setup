-- 01_setup_database.sql
-- Purpose: Setup Database, Schema, Stage, and File Format for AdventureWorksDW

USE ROLE SYSADMIN;

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS ADVENTUREWORKS_DW;
GRANT OWNERSHIP ON DATABASE ADVENTUREWORKS_DW TO ROLE SYSADMIN;
USE DATABASE ADVENTUREWORKS_DW;

-- 2. Create Schema
CREATE SCHEMA IF NOT EXISTS PUBLIC;
GRANT OWNERSHIP ON SCHEMA PUBLIC TO ROLE SYSADMIN;
USE SCHEMA PUBLIC;

-- 3. Create File Format
-- The data files are pipe-delimited (|) and have no header row (based on inspection).
CREATE OR REPLACE FILE FORMAT CSV_PIPE
    TYPE = 'CSV'
    FIELD_DELIMITER = '|'
    SKIP_HEADER = 0
    NULL_IF = ('NULL', 'null', '')
    EMPTY_FIELD_AS_NULL = TRUE
    ENCODING = 'UTF8'; -- Assuming UTF8, typical for these exports

-- 4. Create Stage
-- This stage will hold the CSV files. 
-- You can upload files here using SnowSQL: PUT file://<path_to_files>/*.csv @ADVENTUREWORKS_STAGE;
CREATE OR REPLACE STAGE ADVENTUREWORKS_STAGE
    FILE_FORMAT = CSV_PIPE;
