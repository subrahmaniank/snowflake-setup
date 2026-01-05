-- 02_create_tables.sql
-- Purpose: Create tables for DVD Rental database
-- Source: PostgreSQL DVD Rental Sample Database
-- Converted from PostgreSQL to Snowflake SQL
--
-- PostgreSQL to Snowflake Type Mappings:
--   integer / smallint      → NUMBER(38,0)
--   character varying(n)    → VARCHAR(n)
--   character(n)            → CHAR(n) or VARCHAR(n)
--   text                    → VARCHAR (unlimited)
--   boolean                 → BOOLEAN
--   timestamp               → TIMESTAMP_NTZ
--   date                    → DATE
--   numeric(p,s)            → NUMBER(p,s)
--   bytea                   → VARCHAR (stored as hex string in source)
--   text[]                  → VARCHAR (array serialized as string)
--   tsvector                → VARCHAR (fulltext index serialized)
--   ENUM (mpaa_rating)      → VARCHAR (G, PG, PG-13, R, NC-17)
--   DOMAIN year             → NUMBER(38,0) (year 1901-2155)

USE DATABASE DVDRENTAL;
USE SCHEMA PUBLIC;

-- =============================================
-- Reference/Lookup Tables
-- =============================================

-- 1. actor (200 rows)
-- PostgreSQL: actor_id integer, first_name varchar(45), last_name varchar(45), last_update timestamp
CREATE OR REPLACE TABLE actor (
    actor_id NUMBER(38,0) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    last_update TIMESTAMP_NTZ NOT NULL
);

-- 2. category (16 rows)
-- PostgreSQL: category_id integer, name varchar(25), last_update timestamp
CREATE OR REPLACE TABLE category (
    category_id NUMBER(38,0) NOT NULL,
    name VARCHAR(25) NOT NULL,
    last_update TIMESTAMP_NTZ NOT NULL
);

-- 3. language (6 rows)
-- PostgreSQL: language_id integer, name character(20), last_update timestamp
-- Note: PostgreSQL uses fixed-width CHAR(20), Snowflake VARCHAR preserves trailing spaces
CREATE OR REPLACE TABLE language (
    language_id NUMBER(38,0) NOT NULL,
    name CHAR(20) NOT NULL,
    last_update TIMESTAMP_NTZ NOT NULL
);

-- =============================================
-- Geographic Hierarchy Tables
-- =============================================

-- 4. country (109 rows)
-- PostgreSQL: country_id integer, country varchar(50), last_update timestamp
CREATE OR REPLACE TABLE country (
    country_id NUMBER(38,0) NOT NULL,
    country VARCHAR(50) NOT NULL,
    last_update TIMESTAMP_NTZ NOT NULL
);

-- 5. city (600 rows)
-- PostgreSQL: city_id integer, city varchar(50), country_id smallint, last_update timestamp
CREATE OR REPLACE TABLE city (
    city_id NUMBER(38,0) NOT NULL,
    city VARCHAR(50) NOT NULL,
    country_id NUMBER(38,0) NOT NULL,
    last_update TIMESTAMP_NTZ NOT NULL
);

-- 6. address (603 rows)
-- PostgreSQL: address_id integer, address varchar(50), address2 varchar(50), 
--             district varchar(20), city_id smallint, postal_code varchar(10),
--             phone varchar(20), last_update timestamp
-- Note: district and phone made nullable due to empty values in source data
CREATE OR REPLACE TABLE address (
    address_id NUMBER(38,0) NOT NULL,
    address VARCHAR(50) NOT NULL,
    address2 VARCHAR(50),
    district VARCHAR(20),
    city_id NUMBER(38,0) NOT NULL,
    postal_code VARCHAR(10),
    phone VARCHAR(20),
    last_update TIMESTAMP_NTZ NOT NULL
);

-- =============================================
-- Film Tables
-- =============================================

-- 7. film (1000 rows)
-- PostgreSQL: film_id integer, title varchar(255), description text, release_year year,
--             language_id smallint, rental_duration smallint, rental_rate numeric(4,2),
--             length smallint, replacement_cost numeric(5,2), rating mpaa_rating,
--             last_update timestamp, special_features text[], fulltext tsvector
-- Note: 
--   - 'year' domain maps to NUMBER (1901-2155)
--   - 'mpaa_rating' enum maps to VARCHAR (G, PG, PG-13, R, NC-17)
--   - 'text[]' array serialized as PostgreSQL array string: {item1,item2}
--   - 'tsvector' serialized as PostgreSQL tsvector string
CREATE OR REPLACE TABLE film (
    film_id NUMBER(38,0) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description VARCHAR,
    release_year NUMBER(38,0),
    language_id NUMBER(38,0) NOT NULL,
    rental_duration NUMBER(38,0) NOT NULL DEFAULT 3,
    rental_rate NUMBER(4,2) NOT NULL DEFAULT 4.99,
    length NUMBER(38,0),
    replacement_cost NUMBER(5,2) NOT NULL DEFAULT 19.99,
    rating VARCHAR(10),
    last_update TIMESTAMP_NTZ NOT NULL,
    special_features VARCHAR,
    fulltext VARCHAR
);

-- 8. film_actor (5462 rows)
-- PostgreSQL: actor_id smallint, film_id smallint, last_update timestamp
CREATE OR REPLACE TABLE film_actor (
    actor_id NUMBER(38,0) NOT NULL,
    film_id NUMBER(38,0) NOT NULL,
    last_update TIMESTAMP_NTZ NOT NULL
);

-- 9. film_category (1000 rows)
-- PostgreSQL: film_id smallint, category_id smallint, last_update timestamp
CREATE OR REPLACE TABLE film_category (
    film_id NUMBER(38,0) NOT NULL,
    category_id NUMBER(38,0) NOT NULL,
    last_update TIMESTAMP_NTZ NOT NULL
);

-- =============================================
-- Organizational Tables
-- =============================================

-- 10. staff (2 rows)
-- PostgreSQL: staff_id integer, first_name varchar(45), last_name varchar(45),
--             address_id smallint, email varchar(50), store_id smallint,
--             active boolean, username varchar(16), password varchar(40),
--             last_update timestamp, picture bytea
-- Note: 'bytea' binary data stored as hex-encoded string in source
CREATE OR REPLACE TABLE staff (
    staff_id NUMBER(38,0) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    address_id NUMBER(38,0) NOT NULL,
    email VARCHAR(50),
    store_id NUMBER(38,0) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    username VARCHAR(16) NOT NULL,
    password VARCHAR(40),
    last_update TIMESTAMP_NTZ NOT NULL,
    picture VARCHAR
);

-- 11. store (2 rows)
-- PostgreSQL: store_id integer, manager_staff_id smallint, address_id smallint, last_update timestamp
CREATE OR REPLACE TABLE store (
    store_id NUMBER(38,0) NOT NULL,
    manager_staff_id NUMBER(38,0) NOT NULL,
    address_id NUMBER(38,0) NOT NULL,
    last_update TIMESTAMP_NTZ NOT NULL
);

-- 12. customer (599 rows)
-- PostgreSQL: customer_id integer, store_id smallint, first_name varchar(45),
--             last_name varchar(45), email varchar(50), address_id smallint,
--             activebool boolean, create_date date, last_update timestamp, active integer
CREATE OR REPLACE TABLE customer (
    customer_id NUMBER(38,0) NOT NULL,
    store_id NUMBER(38,0) NOT NULL,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    email VARCHAR(50),
    address_id NUMBER(38,0) NOT NULL,
    activebool BOOLEAN NOT NULL DEFAULT TRUE,
    create_date DATE NOT NULL,
    last_update TIMESTAMP_NTZ,
    active NUMBER(38,0)
);

-- =============================================
-- Inventory Table
-- =============================================

-- 13. inventory (4581 rows)
-- PostgreSQL: inventory_id integer, film_id smallint, store_id smallint, last_update timestamp
CREATE OR REPLACE TABLE inventory (
    inventory_id NUMBER(38,0) NOT NULL,
    film_id NUMBER(38,0) NOT NULL,
    store_id NUMBER(38,0) NOT NULL,
    last_update TIMESTAMP_NTZ NOT NULL
);

-- =============================================
-- Transactional Tables
-- =============================================

-- 14. rental (16044 rows)
-- PostgreSQL: rental_id integer, rental_date timestamp, inventory_id integer,
--             customer_id smallint, return_date timestamp, staff_id smallint, last_update timestamp
CREATE OR REPLACE TABLE rental (
    rental_id NUMBER(38,0) NOT NULL,
    rental_date TIMESTAMP_NTZ NOT NULL,
    inventory_id NUMBER(38,0) NOT NULL,
    customer_id NUMBER(38,0) NOT NULL,
    return_date TIMESTAMP_NTZ,
    staff_id NUMBER(38,0) NOT NULL,
    last_update TIMESTAMP_NTZ NOT NULL
);

-- 15. payment (14596 rows)
-- PostgreSQL: payment_id integer, customer_id smallint, staff_id smallint,
--             rental_id integer, amount numeric(5,2), payment_date timestamp
CREATE OR REPLACE TABLE payment (
    payment_id NUMBER(38,0) NOT NULL,
    customer_id NUMBER(38,0) NOT NULL,
    staff_id NUMBER(38,0) NOT NULL,
    rental_id NUMBER(38,0) NOT NULL,
    amount NUMBER(5,2) NOT NULL,
    payment_date TIMESTAMP_NTZ NOT NULL
);
