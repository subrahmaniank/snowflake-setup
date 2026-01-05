-- 02_create_tables.sql
-- Purpose: Create Tables for AdventureWorksDW
-- Converted from T-SQL to Snowflake SQL

USE DATABASE ADVENTUREWORKS_DW;
USE SCHEMA PUBLIC;

CREATE OR REPLACE TABLE AdventureWorksDWBuildVersion (
    DBVersion VARCHAR(50),
    VersionDate TIMESTAMP
);

CREATE OR REPLACE TABLE DimAccount (
    AccountKey NUMBER(38,0) NOT NULL, -- IDENTITY not supported in same way, usually handled by sequence or just loading data
    ParentAccountKey NUMBER(38,0),
    AccountCodeAlternateKey NUMBER(38,0),
    ParentAccountCodeAlternateKey NUMBER(38,0),
    AccountDescription VARCHAR(50),
    AccountType VARCHAR(50),
    Operator VARCHAR(50),
    CustomMembers VARCHAR(300),
    ValueType VARCHAR(50),
    CustomMemberOptions VARCHAR(200)
);

CREATE OR REPLACE TABLE DimCurrency (
    CurrencyKey NUMBER(38,0) NOT NULL,
    CurrencyAlternateKey CHAR(3) NOT NULL,
    CurrencyName VARCHAR(50) NOT NULL
);

CREATE OR REPLACE TABLE DimCustomer (
    CustomerKey NUMBER(38,0) NOT NULL,
    GeographyKey NUMBER(38,0),
    CustomerAlternateKey VARCHAR(15) NOT NULL,
    Title VARCHAR(8),
    FirstName VARCHAR(50),
    MiddleName VARCHAR(50),
    LastName VARCHAR(50),
    NameStyle BOOLEAN,
    BirthDate DATE,
    MaritalStatus CHAR(1),
    Suffix VARCHAR(10),
    Gender VARCHAR(1),
    EmailAddress VARCHAR(50),
    YearlyIncome NUMBER(19,4),
    TotalChildren NUMBER(38,0),
    NumberChildrenAtHome NUMBER(38,0),
    EnglishEducation VARCHAR(40),
    SpanishEducation VARCHAR(40),
    FrenchEducation VARCHAR(40),
    EnglishOccupation VARCHAR(100),
    SpanishOccupation VARCHAR(100),
    FrenchOccupation VARCHAR(100),
    HouseOwnerFlag CHAR(1),
    NumberCarsOwned NUMBER(38,0),
    AddressLine1 VARCHAR(120),
    AddressLine2 VARCHAR(120),
    Phone VARCHAR(20),
    DateFirstPurchase DATE,
    CommuteDistance VARCHAR(15)
);

CREATE OR REPLACE TABLE DimDate (
    DateKey NUMBER(38,0) NOT NULL,
    FullDateAlternateKey DATE NOT NULL,
    DayNumberOfWeek NUMBER(38,0) NOT NULL,
    EnglishDayNameOfWeek VARCHAR(10) NOT NULL,
    SpanishDayNameOfWeek VARCHAR(10) NOT NULL,
    FrenchDayNameOfWeek VARCHAR(10) NOT NULL,
    DayNumberOfMonth NUMBER(38,0) NOT NULL,
    DayNumberOfYear NUMBER(38,0) NOT NULL,
    WeekNumberOfYear NUMBER(38,0) NOT NULL,
    EnglishMonthName VARCHAR(10) NOT NULL,
    SpanishMonthName VARCHAR(10) NOT NULL,
    FrenchMonthName VARCHAR(10) NOT NULL,
    MonthNumberOfYear NUMBER(38,0) NOT NULL,
    CalendarQuarter NUMBER(38,0) NOT NULL,
    CalendarYear NUMBER(38,0) NOT NULL,
    CalendarSemester NUMBER(38,0) NOT NULL,
    FiscalQuarter NUMBER(38,0) NOT NULL,
    FiscalYear NUMBER(38,0) NOT NULL,
    FiscalSemester NUMBER(38,0) NOT NULL
);

CREATE OR REPLACE TABLE DimDepartmentGroup (
    DepartmentGroupKey NUMBER(38,0) NOT NULL,
    ParentDepartmentGroupKey NUMBER(38,0),
    DepartmentGroupName VARCHAR(50)
);

CREATE OR REPLACE TABLE DimEmployee (
    EmployeeKey NUMBER(38,0) NOT NULL,
    ParentEmployeeKey NUMBER(38,0),
    EmployeeNationalIDAlternateKey VARCHAR(15),
    ParentEmployeeNationalIDAlternateKey VARCHAR(15),
    SalesTerritoryKey NUMBER(38,0),
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    MiddleName VARCHAR(50),
    NameStyle BOOLEAN NOT NULL,
    Title VARCHAR(50),
    HireDate DATE,
    BirthDate DATE,
    LoginID VARCHAR(256),
    EmailAddress VARCHAR(50),
    Phone VARCHAR(25),
    MaritalStatus CHAR(1),
    EmergencyContactName VARCHAR(50),
    EmergencyContactPhone VARCHAR(25),
    SalariedFlag BOOLEAN,
    Gender CHAR(1),
    PayFrequency NUMBER(38,0),
    BaseRate NUMBER(19,4),
    VacationHours NUMBER(38,0),
    SickLeaveHours NUMBER(38,0),
    CurrentFlag BOOLEAN NOT NULL,
    SalesPersonFlag BOOLEAN NOT NULL,
    DepartmentName VARCHAR(50),
    StartDate DATE,
    EndDate DATE,
    Status VARCHAR(50),
    EmployeePhoto BINARY
);

CREATE OR REPLACE TABLE DimGeography (
    GeographyKey NUMBER(38,0) NOT NULL,
    City VARCHAR(30),
    StateProvinceCode VARCHAR(3),
    StateProvinceName VARCHAR(50),
    CountryRegionCode VARCHAR(3),
    EnglishCountryRegionName VARCHAR(50),
    SpanishCountryRegionName VARCHAR(50),
    FrenchCountryRegionName VARCHAR(50),
    PostalCode VARCHAR(15),
    SalesTerritoryKey NUMBER(38,0),
    IpAddressLocator VARCHAR(15)
);

CREATE OR REPLACE TABLE DimOrganization (
    OrganizationKey NUMBER(38,0) NOT NULL,
    ParentOrganizationKey NUMBER(38,0),
    PercentageOfOwnership VARCHAR(16),
    OrganizationName VARCHAR(50),
    CurrencyKey NUMBER(38,0)
);

CREATE OR REPLACE TABLE DimProduct (
    ProductKey NUMBER(38,0) NOT NULL,
    ProductAlternateKey VARCHAR(25),
    ProductSubcategoryKey NUMBER(38,0),
    WeightUnitMeasureCode CHAR(3),
    SizeUnitMeasureCode CHAR(3),
    EnglishProductName VARCHAR(50) NOT NULL,
    SpanishProductName VARCHAR(50) NOT NULL,
    FrenchProductName VARCHAR(50) NOT NULL,
    StandardCost NUMBER(19,4),
    FinishedGoodsFlag BOOLEAN NOT NULL,
    Color VARCHAR(15) NOT NULL,
    SafetyStockLevel NUMBER(38,0),
    ReorderPoint NUMBER(38,0),
    ListPrice NUMBER(19,4),
    Size VARCHAR(50),
    SizeRange VARCHAR(50),
    Weight FLOAT,
    DaysToManufacture NUMBER(38,0),
    ProductLine CHAR(2),
    DealerPrice NUMBER(19,4),
    Class CHAR(2),
    Style CHAR(2),
    ModelName VARCHAR(50),
    LargePhoto BINARY,
    EnglishDescription VARCHAR(400),
    FrenchDescription VARCHAR(400),
    ChineseDescription VARCHAR(400),
    ArabicDescription VARCHAR(400),
    HebrewDescription VARCHAR(400),
    ThaiDescription VARCHAR(400),
    GermanDescription VARCHAR(400),
    JapaneseDescription VARCHAR(400),
    TurkishDescription VARCHAR(400),
    StartDate TIMESTAMP,
    EndDate TIMESTAMP,
    Status VARCHAR(7)
);

CREATE OR REPLACE TABLE DimProductCategory (
    ProductCategoryKey NUMBER(38,0) NOT NULL,
    ProductCategoryAlternateKey NUMBER(38,0),
    EnglishProductCategoryName VARCHAR(50) NOT NULL,
    SpanishProductCategoryName VARCHAR(50) NOT NULL,
    FrenchProductCategoryName VARCHAR(50) NOT NULL
);

CREATE OR REPLACE TABLE DimProductSubcategory (
    ProductSubcategoryKey NUMBER(38,0) NOT NULL,
    ProductSubcategoryAlternateKey NUMBER(38,0),
    EnglishProductSubcategoryName VARCHAR(50) NOT NULL,
    SpanishProductSubcategoryName VARCHAR(50) NOT NULL,
    FrenchProductSubcategoryName VARCHAR(50) NOT NULL,
    ProductCategoryKey NUMBER(38,0)
);

CREATE OR REPLACE TABLE DimPromotion (
    PromotionKey NUMBER(38,0) NOT NULL,
    PromotionAlternateKey NUMBER(38,0),
    EnglishPromotionName VARCHAR(255),
    SpanishPromotionName VARCHAR(255),
    FrenchPromotionName VARCHAR(255),
    DiscountPct FLOAT,
    EnglishPromotionType VARCHAR(50),
    SpanishPromotionType VARCHAR(50),
    FrenchPromotionType VARCHAR(50),
    EnglishPromotionCategory VARCHAR(50),
    SpanishPromotionCategory VARCHAR(50),
    FrenchPromotionCategory VARCHAR(50),
    StartDate TIMESTAMP NOT NULL,
    EndDate TIMESTAMP,
    MinQty NUMBER(38,0),
    MaxQty NUMBER(38,0)
);

CREATE OR REPLACE TABLE DimReseller (
    ResellerKey NUMBER(38,0) NOT NULL,
    GeographyKey NUMBER(38,0),
    ResellerAlternateKey VARCHAR(15),
    Phone VARCHAR(25),
    BusinessType VARCHAR(20) NOT NULL,
    ResellerName VARCHAR(50) NOT NULL,
    NumberEmployees NUMBER(38,0),
    OrderFrequency CHAR(1),
    OrderMonth NUMBER(38,0),
    FirstOrderYear NUMBER(38,0),
    LastOrderYear NUMBER(38,0),
    ProductLine VARCHAR(50),
    AddressLine1 VARCHAR(60),
    AddressLine2 VARCHAR(60),
    AnnualSales NUMBER(19,4),
    BankName VARCHAR(50),
    MinPaymentType NUMBER(38,0),
    MinPaymentAmount NUMBER(19,4),
    AnnualRevenue NUMBER(19,4),
    YearOpened NUMBER(38,0)
);

CREATE OR REPLACE TABLE DimSalesReason (
    SalesReasonKey NUMBER(38,0) NOT NULL,
    SalesReasonAlternateKey NUMBER(38,0) NOT NULL,
    SalesReasonName VARCHAR(50) NOT NULL,
    SalesReasonReasonType VARCHAR(50) NOT NULL
);

CREATE OR REPLACE TABLE DimSalesTerritory (
    SalesTerritoryKey NUMBER(38,0) NOT NULL,
    SalesTerritoryAlternateKey NUMBER(38,0),
    SalesTerritoryRegion VARCHAR(50) NOT NULL,
    SalesTerritoryCountry VARCHAR(50) NOT NULL,
    SalesTerritoryGroup VARCHAR(50),
    SalesTerritoryImage BINARY
);

CREATE OR REPLACE TABLE DimScenario (
    ScenarioKey NUMBER(38,0) NOT NULL,
    ScenarioName VARCHAR(50)
);

CREATE OR REPLACE TABLE FactAdditionalInternationalProductDescription (
    ProductKey NUMBER(38,0) NOT NULL,
    CultureName VARCHAR(50) NOT NULL,
    ProductDescription VARCHAR, -- MAX
    PRIMARY KEY (ProductKey, CultureName)
);

CREATE OR REPLACE TABLE FactCallCenter (
    FactCallCenterID NUMBER(38,0) NOT NULL,
    DateKey NUMBER(38,0) NOT NULL,
    WageType VARCHAR(15) NOT NULL,
    Shift VARCHAR(20) NOT NULL,
    LevelOneOperators NUMBER(38,0) NOT NULL,
    LevelTwoOperators NUMBER(38,0) NOT NULL,
    TotalOperators NUMBER(38,0) NOT NULL,
    Calls NUMBER(38,0) NOT NULL,
    AutomaticResponses NUMBER(38,0) NOT NULL,
    Orders NUMBER(38,0) NOT NULL,
    IssuesRaised NUMBER(38,0) NOT NULL,
    AverageTimePerIssue NUMBER(38,0) NOT NULL,
    ServiceGrade FLOAT NOT NULL,
    Date TIMESTAMP
);

CREATE OR REPLACE TABLE FactCurrencyRate (
    CurrencyKey NUMBER(38,0) NOT NULL,
    DateKey NUMBER(38,0) NOT NULL,
    AverageRate FLOAT NOT NULL,
    EndOfDayRate FLOAT NOT NULL,
    Date TIMESTAMP
);

CREATE OR REPLACE TABLE FactFinance (
    FinanceKey NUMBER(38,0) NOT NULL,
    DateKey NUMBER(38,0) NOT NULL,
    OrganizationKey NUMBER(38,0) NOT NULL,
    DepartmentGroupKey NUMBER(38,0) NOT NULL,
    ScenarioKey NUMBER(38,0) NOT NULL,
    AccountKey NUMBER(38,0) NOT NULL,
    Amount FLOAT NOT NULL,
    Date TIMESTAMP
);

CREATE OR REPLACE TABLE FactInternetSales (
    ProductKey NUMBER(38,0) NOT NULL,
    OrderDateKey NUMBER(38,0) NOT NULL,
    DueDateKey NUMBER(38,0) NOT NULL,
    ShipDateKey NUMBER(38,0) NOT NULL,
    CustomerKey NUMBER(38,0) NOT NULL,
    PromotionKey NUMBER(38,0) NOT NULL,
    CurrencyKey NUMBER(38,0) NOT NULL,
    SalesTerritoryKey NUMBER(38,0) NOT NULL,
    SalesOrderNumber VARCHAR(20) NOT NULL,
    SalesOrderLineNumber NUMBER(38,0) NOT NULL,
    RevisionNumber NUMBER(38,0) NOT NULL,
    OrderQuantity NUMBER(38,0) NOT NULL,
    UnitPrice NUMBER(19,4) NOT NULL,
    ExtendedAmount NUMBER(19,4) NOT NULL,
    UnitPriceDiscountPct FLOAT NOT NULL,
    DiscountAmount FLOAT NOT NULL,
    ProductStandardCost NUMBER(19,4) NOT NULL,
    TotalProductCost NUMBER(19,4) NOT NULL,
    SalesAmount NUMBER(19,4) NOT NULL,
    TaxAmt NUMBER(19,4) NOT NULL,
    Freight NUMBER(19,4) NOT NULL,
    CarrierTrackingNumber VARCHAR(25),
    CustomerPONumber VARCHAR(25),
    OrderDate TIMESTAMP,
    DueDate TIMESTAMP,
    ShipDate TIMESTAMP
);

CREATE OR REPLACE TABLE FactInternetSalesReason (
    SalesOrderNumber VARCHAR(20) NOT NULL,
    SalesOrderLineNumber NUMBER(38,0) NOT NULL,
    SalesReasonKey NUMBER(38,0) NOT NULL
);

CREATE OR REPLACE TABLE FactProductInventory (
    ProductKey NUMBER(38,0) NOT NULL,
    DateKey NUMBER(38,0) NOT NULL,
    MovementDate DATE NOT NULL,
    UnitCost NUMBER(19,4) NOT NULL,
    UnitsIn NUMBER(38,0) NOT NULL,
    UnitsOut NUMBER(38,0) NOT NULL,
    UnitsBalance NUMBER(38,0) NOT NULL
);

CREATE OR REPLACE TABLE FactResellerSales (
    ProductKey NUMBER(38,0) NOT NULL,
    OrderDateKey NUMBER(38,0) NOT NULL,
    DueDateKey NUMBER(38,0) NOT NULL,
    ShipDateKey NUMBER(38,0) NOT NULL,
    ResellerKey NUMBER(38,0) NOT NULL,
    EmployeeKey NUMBER(38,0) NOT NULL,
    PromotionKey NUMBER(38,0) NOT NULL,
    CurrencyKey NUMBER(38,0) NOT NULL,
    SalesTerritoryKey NUMBER(38,0) NOT NULL,
    SalesOrderNumber VARCHAR(20) NOT NULL,
    SalesOrderLineNumber NUMBER(38,0) NOT NULL,
    RevisionNumber NUMBER(38,0),
    OrderQuantity NUMBER(38,0),
    UnitPrice NUMBER(19,4),
    ExtendedAmount NUMBER(19,4),
    UnitPriceDiscountPct FLOAT,
    DiscountAmount FLOAT,
    ProductStandardCost NUMBER(19,4),
    TotalProductCost NUMBER(19,4),
    SalesAmount NUMBER(19,4),
    TaxAmt NUMBER(19,4),
    Freight NUMBER(19,4),
    CarrierTrackingNumber VARCHAR(25),
    CustomerPONumber VARCHAR(25),
    OrderDate TIMESTAMP,
    DueDate TIMESTAMP,
    ShipDate TIMESTAMP
);

CREATE OR REPLACE TABLE FactSalesQuota (
    SalesQuotaKey NUMBER(38,0) NOT NULL,
    EmployeeKey NUMBER(38,0) NOT NULL,
    DateKey NUMBER(38,0) NOT NULL,
    CalendarYear NUMBER(38,0) NOT NULL,
    CalendarQuarter NUMBER(38,0) NOT NULL,
    SalesAmountQuota NUMBER(19,4) NOT NULL,
    Date TIMESTAMP
);

CREATE OR REPLACE TABLE FactSurveyResponse (
    SurveyResponseKey NUMBER(38,0) NOT NULL,
    DateKey NUMBER(38,0) NOT NULL,
    CustomerKey NUMBER(38,0) NOT NULL,
    ProductCategoryKey NUMBER(38,0) NOT NULL,
    EnglishProductCategoryName VARCHAR(50) NOT NULL,
    ProductSubcategoryKey NUMBER(38,0) NOT NULL,
    EnglishProductSubcategoryName VARCHAR(50) NOT NULL,
    Date TIMESTAMP
);

CREATE OR REPLACE TABLE NewFactCurrencyRate (
    AverageRate FLOAT,
    CurrencyID VARCHAR(3),
    CurrencyDate DATE,
    EndOfDayRate FLOAT,
    CurrencyKey NUMBER(38,0),
    DateKey NUMBER(38,0)
);

CREATE OR REPLACE TABLE ProspectiveBuyer (
    ProspectiveBuyerKey NUMBER(38,0) NOT NULL,
    ProspectAlternateKey VARCHAR(15),
    FirstName VARCHAR(50),
    MiddleName VARCHAR(50),
    LastName VARCHAR(50),
    BirthDate TIMESTAMP,
    MaritalStatus CHAR(1),
    Gender VARCHAR(1),
    EmailAddress VARCHAR(50),
    YearlyIncome NUMBER(19,4),
    TotalChildren NUMBER(38,0),
    NumberChildrenAtHome NUMBER(38,0),
    Education VARCHAR(40),
    Occupation VARCHAR(100),
    HouseOwnerFlag CHAR(1),
    NumberCarsOwned NUMBER(38,0),
    AddressLine1 VARCHAR(120),
    AddressLine2 VARCHAR(120),
    City VARCHAR(30),
    StateProvinceCode VARCHAR(3),
    PostalCode VARCHAR(15),
    Phone VARCHAR(20),
    Salutation VARCHAR(8),
    Unknown NUMBER(38,0)
);

CREATE OR REPLACE TABLE DatabaseLog (
    DatabaseLogID NUMBER(38,0) NOT NULL,
    PostTime TIMESTAMP NOT NULL,
    DatabaseUser VARCHAR(128) NOT NULL,
    Event VARCHAR(128) NOT NULL,
    Schema VARCHAR(128),
    Object VARCHAR(128),
    TSQL VARCHAR, -- MAX
    XmlEvent VARIANT NOT NULL
);
