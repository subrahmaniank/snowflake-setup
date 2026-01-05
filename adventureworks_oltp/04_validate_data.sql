-- 04_validate_data.sql
-- Purpose: Validate that data was loaded into AdventureWorks OLTP tables

USE DATABASE ADVENTUREWORKS_OLTP;

-- Create a temporary table to hold expected counts (approximate values from typical AdventureWorks)
CREATE OR REPLACE TEMPORARY TABLE ExpectedCounts (
    SchemaName VARCHAR(50),
    TableName VARCHAR(100),
    ExpectedCount INT
);

-- Note: These expected counts are approximate and may vary slightly based on the version
INSERT INTO ExpectedCounts (SchemaName, TableName, ExpectedCount) VALUES
-- Person schema
('PERSON', 'Address', 19614),
('PERSON', 'AddressType', 6),
('PERSON', 'BusinessEntity', 20777),
('PERSON', 'BusinessEntityAddress', 19614),
('PERSON', 'BusinessEntityContact', 909),
('PERSON', 'ContactType', 20),
('PERSON', 'CountryRegion', 238),
('PERSON', 'EmailAddress', 19972),
('PERSON', 'Password', 19972),
('PERSON', 'Person', 19972),
('PERSON', 'PersonPhone', 19972),
('PERSON', 'PhoneNumberType', 3),
('PERSON', 'StateProvince', 181),
-- HumanResources schema
('HUMANRESOURCES', 'Department', 16),
('HUMANRESOURCES', 'Employee', 290),
('HUMANRESOURCES', 'EmployeeDepartmentHistory', 296),
('HUMANRESOURCES', 'EmployeePayHistory', 316),
('HUMANRESOURCES', 'JobCandidate', 13),
('HUMANRESOURCES', 'Shift', 3),
-- Production schema
('PRODUCTION', 'BillOfMaterials', 2679),
('PRODUCTION', 'Culture', 8),
('PRODUCTION', 'Document', 13),
('PRODUCTION', 'Illustration', 5),
('PRODUCTION', 'Location', 14),
('PRODUCTION', 'Product', 504),
('PRODUCTION', 'ProductCategory', 4),
('PRODUCTION', 'ProductCostHistory', 395),
('PRODUCTION', 'ProductDescription', 762),
('PRODUCTION', 'ProductDocument', 32),
('PRODUCTION', 'ProductInventory', 1069),
('PRODUCTION', 'ProductListPriceHistory', 395),
('PRODUCTION', 'ProductModel', 128),
('PRODUCTION', 'ProductModelIllustration', 7),
('PRODUCTION', 'ProductModelProductDescriptionCulture', 762),
('PRODUCTION', 'ProductPhoto', 101),
('PRODUCTION', 'ProductProductPhoto', 504),
('PRODUCTION', 'ProductReview', 4),
('PRODUCTION', 'ProductSubcategory', 37),
('PRODUCTION', 'ScrapReason', 16),
('PRODUCTION', 'TransactionHistory', 113443),
('PRODUCTION', 'TransactionHistoryArchive', 89253),
('PRODUCTION', 'UnitMeasure', 38),
('PRODUCTION', 'WorkOrder', 72591),
('PRODUCTION', 'WorkOrderRouting', 67131),
-- Purchasing schema
('PURCHASING', 'ProductVendor', 460),
('PURCHASING', 'PurchaseOrderDetail', 8845),
('PURCHASING', 'PurchaseOrderHeader', 4012),
('PURCHASING', 'ShipMethod', 5),
('PURCHASING', 'Vendor', 104),
-- Sales schema
('SALES', 'CountryRegionCurrency', 109),
('SALES', 'CreditCard', 19118),
('SALES', 'Currency', 105),
('SALES', 'CurrencyRate', 13532),
('SALES', 'Customer', 19820),
('SALES', 'PersonCreditCard', 19118),
('SALES', 'SalesOrderDetail', 121317),
('SALES', 'SalesOrderHeader', 31465),
('SALES', 'SalesOrderHeaderSalesReason', 27647),
('SALES', 'SalesPerson', 17),
('SALES', 'SalesPersonQuotaHistory', 163),
('SALES', 'SalesReason', 10),
('SALES', 'SalesTaxRate', 29),
('SALES', 'SalesTerritory', 10),
('SALES', 'SalesTerritoryHistory', 17),
('SALES', 'ShoppingCartItem', 3),
('SALES', 'SpecialOffer', 16),
('SALES', 'SpecialOfferProduct', 538),
('SALES', 'Store', 701);

-- Calculate actual counts and compare
WITH ActualCounts AS (
    -- Person schema
    SELECT 'PERSON' AS SchemaName, 'Address' AS TableName, COUNT(*) AS ActualCount FROM PERSON.Address UNION ALL
    SELECT 'PERSON', 'AddressType', COUNT(*) FROM PERSON.AddressType UNION ALL
    SELECT 'PERSON', 'BusinessEntity', COUNT(*) FROM PERSON.BusinessEntity UNION ALL
    SELECT 'PERSON', 'BusinessEntityAddress', COUNT(*) FROM PERSON.BusinessEntityAddress UNION ALL
    SELECT 'PERSON', 'BusinessEntityContact', COUNT(*) FROM PERSON.BusinessEntityContact UNION ALL
    SELECT 'PERSON', 'ContactType', COUNT(*) FROM PERSON.ContactType UNION ALL
    SELECT 'PERSON', 'CountryRegion', COUNT(*) FROM PERSON.CountryRegion UNION ALL
    SELECT 'PERSON', 'EmailAddress', COUNT(*) FROM PERSON.EmailAddress UNION ALL
    SELECT 'PERSON', 'Password', COUNT(*) FROM PERSON.Password UNION ALL
    SELECT 'PERSON', 'Person', COUNT(*) FROM PERSON.Person UNION ALL
    SELECT 'PERSON', 'PersonPhone', COUNT(*) FROM PERSON.PersonPhone UNION ALL
    SELECT 'PERSON', 'PhoneNumberType', COUNT(*) FROM PERSON.PhoneNumberType UNION ALL
    SELECT 'PERSON', 'StateProvince', COUNT(*) FROM PERSON.StateProvince UNION ALL
    -- HumanResources schema
    SELECT 'HUMANRESOURCES', 'Department', COUNT(*) FROM HUMANRESOURCES.Department UNION ALL
    SELECT 'HUMANRESOURCES', 'Employee', COUNT(*) FROM HUMANRESOURCES.Employee UNION ALL
    SELECT 'HUMANRESOURCES', 'EmployeeDepartmentHistory', COUNT(*) FROM HUMANRESOURCES.EmployeeDepartmentHistory UNION ALL
    SELECT 'HUMANRESOURCES', 'EmployeePayHistory', COUNT(*) FROM HUMANRESOURCES.EmployeePayHistory UNION ALL
    SELECT 'HUMANRESOURCES', 'JobCandidate', COUNT(*) FROM HUMANRESOURCES.JobCandidate UNION ALL
    SELECT 'HUMANRESOURCES', 'Shift', COUNT(*) FROM HUMANRESOURCES.Shift UNION ALL
    -- Production schema
    SELECT 'PRODUCTION', 'BillOfMaterials', COUNT(*) FROM PRODUCTION.BillOfMaterials UNION ALL
    SELECT 'PRODUCTION', 'Culture', COUNT(*) FROM PRODUCTION.Culture UNION ALL
    SELECT 'PRODUCTION', 'Document', COUNT(*) FROM PRODUCTION.Document UNION ALL
    SELECT 'PRODUCTION', 'Illustration', COUNT(*) FROM PRODUCTION.Illustration UNION ALL
    SELECT 'PRODUCTION', 'Location', COUNT(*) FROM PRODUCTION.Location UNION ALL
    SELECT 'PRODUCTION', 'Product', COUNT(*) FROM PRODUCTION.Product UNION ALL
    SELECT 'PRODUCTION', 'ProductCategory', COUNT(*) FROM PRODUCTION.ProductCategory UNION ALL
    SELECT 'PRODUCTION', 'ProductCostHistory', COUNT(*) FROM PRODUCTION.ProductCostHistory UNION ALL
    SELECT 'PRODUCTION', 'ProductDescription', COUNT(*) FROM PRODUCTION.ProductDescription UNION ALL
    SELECT 'PRODUCTION', 'ProductDocument', COUNT(*) FROM PRODUCTION.ProductDocument UNION ALL
    SELECT 'PRODUCTION', 'ProductInventory', COUNT(*) FROM PRODUCTION.ProductInventory UNION ALL
    SELECT 'PRODUCTION', 'ProductListPriceHistory', COUNT(*) FROM PRODUCTION.ProductListPriceHistory UNION ALL
    SELECT 'PRODUCTION', 'ProductModel', COUNT(*) FROM PRODUCTION.ProductModel UNION ALL
    SELECT 'PRODUCTION', 'ProductModelIllustration', COUNT(*) FROM PRODUCTION.ProductModelIllustration UNION ALL
    SELECT 'PRODUCTION', 'ProductModelProductDescriptionCulture', COUNT(*) FROM PRODUCTION.ProductModelProductDescriptionCulture UNION ALL
    SELECT 'PRODUCTION', 'ProductPhoto', COUNT(*) FROM PRODUCTION.ProductPhoto UNION ALL
    SELECT 'PRODUCTION', 'ProductProductPhoto', COUNT(*) FROM PRODUCTION.ProductProductPhoto UNION ALL
    SELECT 'PRODUCTION', 'ProductReview', COUNT(*) FROM PRODUCTION.ProductReview UNION ALL
    SELECT 'PRODUCTION', 'ProductSubcategory', COUNT(*) FROM PRODUCTION.ProductSubcategory UNION ALL
    SELECT 'PRODUCTION', 'ScrapReason', COUNT(*) FROM PRODUCTION.ScrapReason UNION ALL
    SELECT 'PRODUCTION', 'TransactionHistory', COUNT(*) FROM PRODUCTION.TransactionHistory UNION ALL
    SELECT 'PRODUCTION', 'TransactionHistoryArchive', COUNT(*) FROM PRODUCTION.TransactionHistoryArchive UNION ALL
    SELECT 'PRODUCTION', 'UnitMeasure', COUNT(*) FROM PRODUCTION.UnitMeasure UNION ALL
    SELECT 'PRODUCTION', 'WorkOrder', COUNT(*) FROM PRODUCTION.WorkOrder UNION ALL
    SELECT 'PRODUCTION', 'WorkOrderRouting', COUNT(*) FROM PRODUCTION.WorkOrderRouting UNION ALL
    -- Purchasing schema
    SELECT 'PURCHASING', 'ProductVendor', COUNT(*) FROM PURCHASING.ProductVendor UNION ALL
    SELECT 'PURCHASING', 'PurchaseOrderDetail', COUNT(*) FROM PURCHASING.PurchaseOrderDetail UNION ALL
    SELECT 'PURCHASING', 'PurchaseOrderHeader', COUNT(*) FROM PURCHASING.PurchaseOrderHeader UNION ALL
    SELECT 'PURCHASING', 'ShipMethod', COUNT(*) FROM PURCHASING.ShipMethod UNION ALL
    SELECT 'PURCHASING', 'Vendor', COUNT(*) FROM PURCHASING.Vendor UNION ALL
    -- Sales schema
    SELECT 'SALES', 'CountryRegionCurrency', COUNT(*) FROM SALES.CountryRegionCurrency UNION ALL
    SELECT 'SALES', 'CreditCard', COUNT(*) FROM SALES.CreditCard UNION ALL
    SELECT 'SALES', 'Currency', COUNT(*) FROM SALES.Currency UNION ALL
    SELECT 'SALES', 'CurrencyRate', COUNT(*) FROM SALES.CurrencyRate UNION ALL
    SELECT 'SALES', 'Customer', COUNT(*) FROM SALES.Customer UNION ALL
    SELECT 'SALES', 'PersonCreditCard', COUNT(*) FROM SALES.PersonCreditCard UNION ALL
    SELECT 'SALES', 'SalesOrderDetail', COUNT(*) FROM SALES.SalesOrderDetail UNION ALL
    SELECT 'SALES', 'SalesOrderHeader', COUNT(*) FROM SALES.SalesOrderHeader UNION ALL
    SELECT 'SALES', 'SalesOrderHeaderSalesReason', COUNT(*) FROM SALES.SalesOrderHeaderSalesReason UNION ALL
    SELECT 'SALES', 'SalesPerson', COUNT(*) FROM SALES.SalesPerson UNION ALL
    SELECT 'SALES', 'SalesPersonQuotaHistory', COUNT(*) FROM SALES.SalesPersonQuotaHistory UNION ALL
    SELECT 'SALES', 'SalesReason', COUNT(*) FROM SALES.SalesReason UNION ALL
    SELECT 'SALES', 'SalesTaxRate', COUNT(*) FROM SALES.SalesTaxRate UNION ALL
    SELECT 'SALES', 'SalesTerritory', COUNT(*) FROM SALES.SalesTerritory UNION ALL
    SELECT 'SALES', 'SalesTerritoryHistory', COUNT(*) FROM SALES.SalesTerritoryHistory UNION ALL
    SELECT 'SALES', 'ShoppingCartItem', COUNT(*) FROM SALES.ShoppingCartItem UNION ALL
    SELECT 'SALES', 'SpecialOffer', COUNT(*) FROM SALES.SpecialOffer UNION ALL
    SELECT 'SALES', 'SpecialOfferProduct', COUNT(*) FROM SALES.SpecialOfferProduct UNION ALL
    SELECT 'SALES', 'Store', COUNT(*) FROM SALES.Store
)
SELECT 
    e.SchemaName,
    e.TableName,
    e.ExpectedCount,
    a.ActualCount,
    CASE 
        WHEN a.ActualCount >= e.ExpectedCount * 0.9 AND a.ActualCount <= e.ExpectedCount * 1.1 THEN 'PASS'
        WHEN a.ActualCount > 0 THEN 'CHECK'
        ELSE 'FAIL'
    END AS Status,
    CASE
        WHEN a.ActualCount = 0 THEN 'No data loaded'
        WHEN a.ActualCount < e.ExpectedCount THEN 'Less data than expected'
        WHEN a.ActualCount > e.ExpectedCount THEN 'More data than expected'
        ELSE 'OK'
    END AS Notes
FROM ExpectedCounts e
LEFT JOIN ActualCounts a ON e.SchemaName = a.SchemaName AND e.TableName = a.TableName
ORDER BY Status DESC, e.SchemaName, e.TableName;

-- Summary statistics
SELECT 
    'TOTAL TABLES' AS Metric,
    COUNT(*) AS Value
FROM ExpectedCounts
UNION ALL
SELECT 
    'TABLES WITH DATA',
    COUNT(*)
FROM (
    SELECT 'PERSON' AS SchemaName, 'Address' AS TableName, COUNT(*) AS cnt FROM PERSON.Address UNION ALL
    SELECT 'PERSON', 'AddressType', COUNT(*) FROM PERSON.AddressType UNION ALL
    SELECT 'PERSON', 'BusinessEntity', COUNT(*) FROM PERSON.BusinessEntity UNION ALL
    SELECT 'SALES', 'Customer', COUNT(*) FROM SALES.Customer UNION ALL
    SELECT 'SALES', 'SalesOrderHeader', COUNT(*) FROM SALES.SalesOrderHeader UNION ALL
    SELECT 'PRODUCTION', 'Product', COUNT(*) FROM PRODUCTION.Product
) t WHERE cnt > 0;

