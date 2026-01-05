# download_data.ps1
# Downloads AdventureWorks OLTP CSV data files from Microsoft's GitHub repository
$baseUrl = "https://raw.githubusercontent.com/microsoft/sql-server-samples/master/samples/databases/adventure-works/oltp-install-script/"
$files = @(
    "Address.csv",
    "AddressType.csv",
    "BillOfMaterials.csv",
    "BusinessEntity.csv",
    "BusinessEntityAddress.csv",
    "BusinessEntityContact.csv",
    "ContactType.csv",
    "CountryRegion.csv",
    "CountryRegionCurrency.csv",
    "CreditCard.csv",
    "Culture.csv",
    "Currency.csv",
    "CurrencyRate.csv",
    "Customer.csv",
    "Department.csv",
    "Document.csv",
    "EmailAddress.csv",
    "Employee.csv",
    "EmployeeDepartmentHistory.csv",
    "EmployeePayHistory.csv",
    "Illustration.csv",
    "JobCandidate.csv",
    "Location.csv",
    "Password.csv",
    "Person.csv",
    "PersonCreditCard.csv",
    "PersonPhone.csv",
    "PhoneNumberType.csv",
    "Product.csv",
    "ProductCategory.csv",
    "ProductCostHistory.csv",
    "ProductDescription.csv",
    "ProductDocument.csv",
    "ProductInventory.csv",
    "ProductListPriceHistory.csv",
    "ProductModel.csv",
    "ProductModelIllustration.csv",
    "ProductModelProductDescriptionCulture.csv",
    "ProductPhoto.csv",
    "ProductProductPhoto.csv",
    "ProductReview.csv",
    "ProductSubcategory.csv",
    "ProductVendor.csv",
    "PurchaseOrderDetail.csv",
    "PurchaseOrderHeader.csv",
    "SalesOrderDetail.csv",
    "SalesOrderHeader.csv",
    "SalesOrderHeaderSalesReason.csv",
    "SalesPerson.csv",
    "SalesPersonQuotaHistory.csv",
    "SalesReason.csv",
    "SalesTaxRate.csv",
    "SalesTerritory.csv",
    "SalesTerritoryHistory.csv",
    "ScrapReason.csv",
    "Shift.csv",
    "ShipMethod.csv",
    "ShoppingCartItem.csv",
    "SpecialOffer.csv",
    "SpecialOfferProduct.csv",
    "StateProvince.csv",
    "Store.csv",
    "TransactionHistory.csv",
    "TransactionHistoryArchive.csv",
    "UnitMeasure.csv",
    "Vendor.csv",
    "WorkOrder.csv",
    "WorkOrderRouting.csv"
)

$outputDir = "data"
if (!(Test-Path -Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir | Out-Null
}

foreach ($file in $files) {
    $url = $baseUrl + $file
    $outputFile = Join-Path $outputDir $file
    Write-Host "Downloading $file..."
    try {
        Invoke-WebRequest -Uri $url -OutFile $outputFile
    } catch {
        Write-Warning "Failed to download $file : $_"
    }
}

Write-Host "Download complete. Files are in $outputDir folder." -ForegroundColor Green

