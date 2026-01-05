-- 04_validate_data.sql
-- Purpose: Validate data loaded into DVD Rental tables

USE DATABASE DVDRENTAL;
USE SCHEMA PUBLIC;

-- Create temporary table with expected row counts
CREATE OR REPLACE TEMPORARY TABLE ExpectedCounts (
    TableName VARCHAR(50),
    ExpectedCount NUMBER(38,0)
);

INSERT INTO ExpectedCounts (TableName, ExpectedCount) VALUES
('actor', 200),
('address', 603),
('category', 16),
('city', 600),
('country', 109),
('customer', 599),
('film', 1000),
('film_actor', 5462),
('film_category', 1000),
('inventory', 4581),
('language', 6),
('payment', 14596),
('rental', 16044),
('staff', 2),
('store', 2);

-- Calculate actual counts and compare
WITH ActualCounts AS (
    SELECT 'actor' AS TableName, COUNT(*) AS ActualCount FROM actor UNION ALL
    SELECT 'address', COUNT(*) FROM address UNION ALL
    SELECT 'category', COUNT(*) FROM category UNION ALL
    SELECT 'city', COUNT(*) FROM city UNION ALL
    SELECT 'country', COUNT(*) FROM country UNION ALL
    SELECT 'customer', COUNT(*) FROM customer UNION ALL
    SELECT 'film', COUNT(*) FROM film UNION ALL
    SELECT 'film_actor', COUNT(*) FROM film_actor UNION ALL
    SELECT 'film_category', COUNT(*) FROM film_category UNION ALL
    SELECT 'inventory', COUNT(*) FROM inventory UNION ALL
    SELECT 'language', COUNT(*) FROM language UNION ALL
    SELECT 'payment', COUNT(*) FROM payment UNION ALL
    SELECT 'rental', COUNT(*) FROM rental UNION ALL
    SELECT 'staff', COUNT(*) FROM staff UNION ALL
    SELECT 'store', COUNT(*) FROM store
)
SELECT 
    e.TableName,
    e.ExpectedCount,
    a.ActualCount,
    CASE 
        WHEN a.ActualCount = e.ExpectedCount THEN 'PASS'
        WHEN a.ActualCount > e.ExpectedCount THEN 'CHECK'
        WHEN a.ActualCount = 0 THEN 'FAIL'
        ELSE 'PASS'
    END AS Status,
    CASE 
        WHEN a.ActualCount = e.ExpectedCount THEN 'OK'
        WHEN a.ActualCount = 0 THEN 'No data loaded'
        WHEN a.ActualCount < e.ExpectedCount THEN 'Less data than expected'
        ELSE 'More data than expected'
    END AS Notes
FROM ExpectedCounts e
LEFT JOIN ActualCounts a ON e.TableName = a.TableName
ORDER BY e.TableName;

-- Summary
SELECT 
    'TOTAL TABLES' AS Metric, 
    COUNT(*) AS Value 
FROM ExpectedCounts
UNION ALL
SELECT 
    'TABLES WITH DATA',
    COUNT(*)
FROM (
    SELECT 'actor' AS t, COUNT(*) AS c FROM actor WHERE 1=1 UNION ALL
    SELECT 'address', COUNT(*) FROM address UNION ALL
    SELECT 'category', COUNT(*) FROM category UNION ALL
    SELECT 'city', COUNT(*) FROM city UNION ALL
    SELECT 'country', COUNT(*) FROM country UNION ALL
    SELECT 'customer', COUNT(*) FROM customer UNION ALL
    SELECT 'film', COUNT(*) FROM film UNION ALL
    SELECT 'film_actor', COUNT(*) FROM film_actor UNION ALL
    SELECT 'film_category', COUNT(*) FROM film_category UNION ALL
    SELECT 'inventory', COUNT(*) FROM inventory UNION ALL
    SELECT 'language', COUNT(*) FROM language UNION ALL
    SELECT 'payment', COUNT(*) FROM payment UNION ALL
    SELECT 'rental', COUNT(*) FROM rental UNION ALL
    SELECT 'staff', COUNT(*) FROM staff UNION ALL
    SELECT 'store', COUNT(*) FROM store
) x WHERE c > 0;
