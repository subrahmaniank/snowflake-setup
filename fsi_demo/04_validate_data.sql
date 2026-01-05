-- 04_validate_data.sql
-- Purpose: Validate data loaded into FSI Demo tables

USE DATABASE FSI_DEMO;
USE SCHEMA PUBLIC;

-- Expected row counts (from CSV files):
-- asset_info.csv: 10 rows
-- pricing_info.csv: 2516 rows
-- historic_pricing_info.csv: 2516 rows
-- account_info.csv: 100 rows
-- portfolio.csv: 300 rows
-- portfolio_asset_map.csv: 2500 rows
-- transaction_info.csv: 629011 rows
-- generated_name_info.csv: 5000 rows

-- Display row counts for all tables with expected counts
SELECT 
    TableName,
    RowCount,
    ExpectedCount,
    CASE WHEN RowCount = ExpectedCount THEN 'PASS' ELSE 'FAIL' END AS Status
FROM (
    SELECT 'Asset_Info' AS TableName, COUNT(*) AS RowCount, 10 AS ExpectedCount FROM Asset_Info
    UNION ALL
    SELECT 'Pricing_Info', COUNT(*), 2516 FROM Pricing_Info
    UNION ALL
    SELECT 'Historical_Pricing_Info', COUNT(*), 2516 FROM Historical_Pricing_Info
    UNION ALL
    SELECT 'account_info', COUNT(*), 100 FROM account_info
    UNION ALL
    SELECT 'portfolio', COUNT(*), 300 FROM portfolio
    UNION ALL
    SELECT 'portfolio_asset_map', COUNT(*), 2500 FROM portfolio_asset_map
    UNION ALL
    SELECT 'transaction_info', COUNT(*), 629011 FROM transaction_info
    UNION ALL
    SELECT 'generated_name_info', COUNT(*), 5000 FROM generated_name_info
) counts
ORDER BY TableName;

-- Summary statistics
SELECT 
    'TOTAL TABLES' AS Metric, 
    8 AS Value
UNION ALL
SELECT 
    'TOTAL EXPECTED ROWS',
    642443  -- 10 + 2516 + 2516 + 100 + 300 + 2500 + 629011 + 5000
UNION ALL
SELECT 
    'TABLES WITH DATA',
    (SELECT COUNT(*) FROM (
        SELECT 'Asset_Info' AS t, COUNT(*) AS c FROM Asset_Info UNION ALL
        SELECT 'Pricing_Info', COUNT(*) FROM Pricing_Info UNION ALL
        SELECT 'Historical_Pricing_Info', COUNT(*) FROM Historical_Pricing_Info UNION ALL
        SELECT 'account_info', COUNT(*) FROM account_info UNION ALL
        SELECT 'portfolio', COUNT(*) FROM portfolio UNION ALL
        SELECT 'portfolio_asset_map', COUNT(*) FROM portfolio_asset_map UNION ALL
        SELECT 'transaction_info', COUNT(*) FROM transaction_info UNION ALL
        SELECT 'generated_name_info', COUNT(*) FROM generated_name_info
    ) x WHERE c > 0)
UNION ALL
SELECT 
    'TABLES PASSING VALIDATION',
    (SELECT COUNT(*) FROM (
        SELECT CASE WHEN COUNT(*) = 10 THEN 1 ELSE 0 END AS pass FROM Asset_Info UNION ALL
        SELECT CASE WHEN COUNT(*) = 2516 THEN 1 ELSE 0 END FROM Pricing_Info UNION ALL
        SELECT CASE WHEN COUNT(*) = 2516 THEN 1 ELSE 0 END FROM Historical_Pricing_Info UNION ALL
        SELECT CASE WHEN COUNT(*) = 100 THEN 1 ELSE 0 END FROM account_info UNION ALL
        SELECT CASE WHEN COUNT(*) = 300 THEN 1 ELSE 0 END FROM portfolio UNION ALL
        SELECT CASE WHEN COUNT(*) = 2500 THEN 1 ELSE 0 END FROM portfolio_asset_map UNION ALL
        SELECT CASE WHEN COUNT(*) = 629011 THEN 1 ELSE 0 END FROM transaction_info UNION ALL
        SELECT CASE WHEN COUNT(*) = 5000 THEN 1 ELSE 0 END FROM generated_name_info
    ) x WHERE pass = 1);

-- Sample data from key tables
SELECT 'Sample Asset_Info:' AS Info;
SELECT * FROM Asset_Info LIMIT 5;

SELECT 'Sample account_info:' AS Info;
SELECT * FROM account_info LIMIT 5;

SELECT 'Sample portfolio:' AS Info;
SELECT * FROM portfolio LIMIT 5;

SELECT 'Sample transaction_info:' AS Info;
SELECT * FROM transaction_info LIMIT 5;

-- Verify UDF works
SELECT 'Testing get_random_date function:' AS Info;
SELECT 
    get_random_date(365, 'past', CURRENT_DATE()) AS past_date,
    get_random_date(365, 'future', CURRENT_DATE()) AS future_date,
    get_random_date(365, 'random', CURRENT_DATE()) AS random_date;
