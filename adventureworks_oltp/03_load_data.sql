-- 03_load_data.sql
-- Purpose: Load data into AdventureWorks OLTP tables from Stage

USE DATABASE ADVENTUREWORKS_OLTP;

-- =============================================
-- Person Schema Tables
-- =============================================

-- Load Address
COPY INTO PERSON.Address
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Address.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load AddressType
COPY INTO PERSON.AddressType
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/AddressType.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load BusinessEntity (preprocessed to tab-delimited)
COPY INTO PERSON.BusinessEntity
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/BusinessEntity.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load BusinessEntityAddress (preprocessed to tab-delimited)
COPY INTO PERSON.BusinessEntityAddress
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/BusinessEntityAddress.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load BusinessEntityContact (preprocessed to tab-delimited)
COPY INTO PERSON.BusinessEntityContact
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/BusinessEntityContact.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ContactType
COPY INTO PERSON.ContactType
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ContactType.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load CountryRegion
COPY INTO PERSON.CountryRegion
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/CountryRegion.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load EmailAddress (preprocessed to tab-delimited)
COPY INTO PERSON.EmailAddress
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/EmailAddress.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load Password (preprocessed to tab-delimited)
COPY INTO PERSON.Password
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Password.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load Person (preprocessed to tab-delimited, has XML in VARIANT columns)
COPY INTO PERSON.Person
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Person.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB)
ON_ERROR = 'CONTINUE';

-- Load PersonPhone (preprocessed to tab-delimited)
COPY INTO PERSON.PersonPhone
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/PersonPhone.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load PhoneNumberType (preprocessed to tab-delimited)
COPY INTO PERSON.PhoneNumberType
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/PhoneNumberType.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load StateProvince
COPY INTO PERSON.StateProvince
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/StateProvince.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- =============================================
-- HumanResources Schema Tables
-- =============================================

-- Load Department
COPY INTO HUMANRESOURCES.Department
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Department.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load Employee
COPY INTO HUMANRESOURCES.Employee
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Employee.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load EmployeeDepartmentHistory
COPY INTO HUMANRESOURCES.EmployeeDepartmentHistory
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/EmployeeDepartmentHistory.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load EmployeePayHistory
COPY INTO HUMANRESOURCES.EmployeePayHistory
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/EmployeePayHistory.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load JobCandidate (preprocessed to tab-delimited, has XML)
COPY INTO HUMANRESOURCES.JobCandidate
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/JobCandidate.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB)
ON_ERROR = 'CONTINUE';

-- Load Shift
COPY INTO HUMANRESOURCES.Shift
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Shift.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- =============================================
-- Production Schema Tables
-- =============================================

-- Load BillOfMaterials
COPY INTO PRODUCTION.BillOfMaterials
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/BillOfMaterials.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load Culture
COPY INTO PRODUCTION.Culture
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Culture.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load Document (preprocessed to tab-delimited)
COPY INTO PRODUCTION.Document
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Document.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB)
ON_ERROR = 'CONTINUE';

-- Load Illustration (preprocessed to tab-delimited, has XML)
COPY INTO PRODUCTION.Illustration
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Illustration.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB)
ON_ERROR = 'CONTINUE';

-- Load Location
COPY INTO PRODUCTION.Location
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Location.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load Product
COPY INTO PRODUCTION.Product
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Product.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ProductCategory
COPY INTO PRODUCTION.ProductCategory
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductCategory.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ProductCostHistory
COPY INTO PRODUCTION.ProductCostHistory
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductCostHistory.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ProductDescription
COPY INTO PRODUCTION.ProductDescription
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductDescription.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ProductDocument
COPY INTO PRODUCTION.ProductDocument
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductDocument.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ProductInventory
COPY INTO PRODUCTION.ProductInventory
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductInventory.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ProductListPriceHistory
COPY INTO PRODUCTION.ProductListPriceHistory
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductListPriceHistory.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ProductModel (preprocessed to tab-delimited, has XML)
COPY INTO PRODUCTION.ProductModel
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductModel.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB)
ON_ERROR = 'CONTINUE';

-- Load ProductModelIllustration
COPY INTO PRODUCTION.ProductModelIllustration
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductModelIllustration.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ProductModelProductDescriptionCulture
COPY INTO PRODUCTION.ProductModelProductDescriptionCulture
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductModelProductDescriptionCulture.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ProductPhoto (preprocessed to tab-delimited, has binary data)
COPY INTO PRODUCTION.ProductPhoto
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductPhoto.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB)
ON_ERROR = 'CONTINUE';

-- Load ProductProductPhoto
COPY INTO PRODUCTION.ProductProductPhoto
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductProductPhoto.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ProductReview (has multi-line Comments field)
COPY INTO PRODUCTION.ProductReview
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductReview.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB, ERROR_ON_COLUMN_COUNT_MISMATCH = FALSE)
ON_ERROR = 'CONTINUE';

-- Load ProductSubcategory
COPY INTO PRODUCTION.ProductSubcategory
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductSubcategory.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ScrapReason
COPY INTO PRODUCTION.ScrapReason
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ScrapReason.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load TransactionHistory
COPY INTO PRODUCTION.TransactionHistory
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/TransactionHistory.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load TransactionHistoryArchive
COPY INTO PRODUCTION.TransactionHistoryArchive
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/TransactionHistoryArchive.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load UnitMeasure
COPY INTO PRODUCTION.UnitMeasure
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/UnitMeasure.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load WorkOrder
COPY INTO PRODUCTION.WorkOrder
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/WorkOrder.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load WorkOrderRouting
COPY INTO PRODUCTION.WorkOrderRouting
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/WorkOrderRouting.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- =============================================
-- Purchasing Schema Tables
-- =============================================

-- Load ProductVendor
COPY INTO PURCHASING.ProductVendor
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ProductVendor.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load PurchaseOrderDetail
COPY INTO PURCHASING.PurchaseOrderDetail
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/PurchaseOrderDetail.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load PurchaseOrderHeader
COPY INTO PURCHASING.PurchaseOrderHeader
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/PurchaseOrderHeader.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ShipMethod
COPY INTO PURCHASING.ShipMethod
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ShipMethod.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load Vendor
COPY INTO PURCHASING.Vendor
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Vendor.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- =============================================
-- Sales Schema Tables
-- =============================================

-- Load CountryRegionCurrency
COPY INTO SALES.CountryRegionCurrency
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/CountryRegionCurrency.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load CreditCard
COPY INTO SALES.CreditCard
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/CreditCard.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load Currency
COPY INTO SALES.Currency
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Currency.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load CurrencyRate
COPY INTO SALES.CurrencyRate
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/CurrencyRate.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load Customer
COPY INTO SALES.Customer
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Customer.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load PersonCreditCard
COPY INTO SALES.PersonCreditCard
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/PersonCreditCard.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load SalesOrderDetail
COPY INTO SALES.SalesOrderDetail
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/SalesOrderDetail.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load SalesOrderHeader
COPY INTO SALES.SalesOrderHeader
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/SalesOrderHeader.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load SalesOrderHeaderSalesReason
COPY INTO SALES.SalesOrderHeaderSalesReason
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/SalesOrderHeaderSalesReason.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load SalesPerson
COPY INTO SALES.SalesPerson
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/SalesPerson.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load SalesPersonQuotaHistory
COPY INTO SALES.SalesPersonQuotaHistory
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/SalesPersonQuotaHistory.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load SalesReason
COPY INTO SALES.SalesReason
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/SalesReason.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load SalesTaxRate
COPY INTO SALES.SalesTaxRate
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/SalesTaxRate.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load SalesTerritory
COPY INTO SALES.SalesTerritory
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/SalesTerritory.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load SalesTerritoryHistory
COPY INTO SALES.SalesTerritoryHistory
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/SalesTerritoryHistory.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load ShoppingCartItem
COPY INTO SALES.ShoppingCartItem
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/ShoppingCartItem.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load SpecialOffer
COPY INTO SALES.SpecialOffer
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/SpecialOffer.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load SpecialOfferProduct
COPY INTO SALES.SpecialOfferProduct
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/SpecialOfferProduct.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB);

-- Load Store (preprocessed to tab-delimited, has XML)
COPY INTO SALES.Store
FROM @PUBLIC.ADVENTUREWORKS_OLTP_STAGE/Store.csv
FILE_FORMAT = (FORMAT_NAME = PUBLIC.CSV_TAB)
ON_ERROR = 'CONTINUE';

