# download_data.ps1
$baseUrl = "https://raw.githubusercontent.com/microsoft/sql-server-samples/master/samples/databases/adventure-works/data-warehouse-install-script/"
$files = @(
    "DatabaseLog.csv",
    "DimAccount.csv",
    "DimCurrency.csv",
    "DimCustomer.csv",
    "DimDate.csv",
    "DimDepartmentGroup.csv",
    "DimEmployee.csv",
    "DimGeography.csv",
    "DimOrganization.csv",
    "DimProduct.csv",
    "DimProductCategory.csv",
    "DimProductSubcategory.csv",
    "DimPromotion.csv",
    "DimReseller.csv",
    "DimSalesReason.csv",
    "DimSalesTerritory.csv",
    "DimScenario.csv",
    "FactAdditionalInternationalProductDescription.csv",
    "FactCallCenter.csv",
    "FactCurrencyRate.csv",
    "FactFinance.csv",
    "FactInternetSales.csv",
    "FactInternetSalesReason.csv",
    "FactProductInventory.csv",
    "FactResellerSales.csv",
    "FactSalesQuota.csv",
    "FactSurveyResponse.csv",
    "NewFactCurrencyRate.csv",
    "ProspectiveBuyer.csv"
)

$outputDir = "data"
if (!(Test-Path -Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir | Out-Null
}

foreach ($file in $files) {
    $url = $baseUrl + $file
    $outputFile = Join-Path $outputDir $file
    Write-Host "Downloading $file..."
    Invoke-WebRequest -Uri $url -OutFile $outputFile
}

Write-Host "Download complete. Files are in $outputDir folder."
