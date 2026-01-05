-- 03_load_data.sql
-- Purpose: Load data into AdventureWorksDW tables from Stage

USE DATABASE ADVENTUREWORKS_DW;
USE SCHEMA PUBLIC;

-- Load DimAccount
COPY INTO DimAccount
FROM @ADVENTUREWORKS_STAGE/DimAccount.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimCurrency
COPY INTO DimCurrency
FROM @ADVENTUREWORKS_STAGE/DimCurrency.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimCustomer
COPY INTO DimCustomer
FROM @ADVENTUREWORKS_STAGE/DimCustomer.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimDate
COPY INTO DimDate
FROM @ADVENTUREWORKS_STAGE/DimDate.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimDepartmentGroup
COPY INTO DimDepartmentGroup
FROM @ADVENTUREWORKS_STAGE/DimDepartmentGroup.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimEmployee
COPY INTO DimEmployee
FROM @ADVENTUREWORKS_STAGE/DimEmployee.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimGeography
COPY INTO DimGeography
FROM @ADVENTUREWORKS_STAGE/DimGeography.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimOrganization
COPY INTO DimOrganization
FROM @ADVENTUREWORKS_STAGE/DimOrganization.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimProduct
COPY INTO DimProduct
FROM @ADVENTUREWORKS_STAGE/DimProduct.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimProductCategory
COPY INTO DimProductCategory
FROM @ADVENTUREWORKS_STAGE/DimProductCategory.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimProductSubcategory
COPY INTO DimProductSubcategory
FROM @ADVENTUREWORKS_STAGE/DimProductSubcategory.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimPromotion
COPY INTO DimPromotion
FROM @ADVENTUREWORKS_STAGE/DimPromotion.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimReseller
COPY INTO DimReseller
FROM @ADVENTUREWORKS_STAGE/DimReseller.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimSalesReason
COPY INTO DimSalesReason
FROM @ADVENTUREWORKS_STAGE/DimSalesReason.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimSalesTerritory
COPY INTO DimSalesTerritory
FROM @ADVENTUREWORKS_STAGE/DimSalesTerritory.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DimScenario
COPY INTO DimScenario
FROM @ADVENTUREWORKS_STAGE/DimScenario.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load FactAdditionalInternationalProductDescription
COPY INTO FactAdditionalInternationalProductDescription
FROM @ADVENTUREWORKS_STAGE/FactAdditionalInternationalProductDescription.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load FactCallCenter
COPY INTO FactCallCenter
FROM @ADVENTUREWORKS_STAGE/FactCallCenter.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load FactCurrencyRate
COPY INTO FactCurrencyRate
FROM @ADVENTUREWORKS_STAGE/FactCurrencyRate.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load FactFinance
COPY INTO FactFinance
FROM @ADVENTUREWORKS_STAGE/FactFinance.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load FactInternetSales
COPY INTO FactInternetSales
FROM @ADVENTUREWORKS_STAGE/FactInternetSales.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load FactInternetSalesReason
COPY INTO FactInternetSalesReason
FROM @ADVENTUREWORKS_STAGE/FactInternetSalesReason.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load FactProductInventory
COPY INTO FactProductInventory
FROM @ADVENTUREWORKS_STAGE/FactProductInventory.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load FactResellerSales
COPY INTO FactResellerSales
FROM @ADVENTUREWORKS_STAGE/FactResellerSales.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load FactSalesQuota
COPY INTO FactSalesQuota
FROM @ADVENTUREWORKS_STAGE/FactSalesQuota.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load FactSurveyResponse
COPY INTO FactSurveyResponse
FROM @ADVENTUREWORKS_STAGE/FactSurveyResponse.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load NewFactCurrencyRate
COPY INTO NewFactCurrencyRate
FROM @ADVENTUREWORKS_STAGE/NewFactCurrencyRate.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load ProspectiveBuyer
COPY INTO ProspectiveBuyer
FROM @ADVENTUREWORKS_STAGE/ProspectiveBuyer.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);

-- Load DatabaseLog
COPY INTO DatabaseLog
FROM @ADVENTUREWORKS_STAGE/DatabaseLog.csv
FILE_FORMAT = (FORMAT_NAME = CSV_PIPE);
