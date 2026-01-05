# deploy.ps1
# Automates the deployment of AdventureWorks OLTP to Snowflake using SnowSQL

param(
    [Parameter(Mandatory=$true)]
    [string]$Account,
    
    [Parameter(Mandatory=$true)]
    [string]$Username,

    [Parameter(Mandatory=$false)]
    [string]$Role = "SYSADMIN",

    [Parameter(Mandatory=$false)]
    [string]$Warehouse = "COMPUTE_WH"
)

$scriptDir = $PSScriptRoot
$dataDir = Join-Path $scriptDir "data"

# Check if SnowSQL is available
if (!(Get-Command snowsql -ErrorAction SilentlyContinue)) {
    Write-Error "SnowSQL is not found in PATH. Please ensure it is installed and added to your PATH."
    exit 1
}

# Check if data directory exists
if (!(Test-Path -Path $dataDir)) {
    Write-Host "Data directory not found. Running download_data.ps1..." -ForegroundColor Yellow
    & "$scriptDir\download_data.ps1"
}

# Check if data files exist
$csvFiles = Get-ChildItem -Path $dataDir -Filter "*.csv" -ErrorAction SilentlyContinue
if ($csvFiles.Count -eq 0) {
    Write-Error "No CSV files found in data directory. Please run download_data.ps1 first."
    exit 1
}

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "AdventureWorks OLTP Snowflake Deployment" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# 1. Setup Database
Write-Host "Step 1: Setting up Database and Schemas..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -f "$scriptDir\01_setup_database.sql"
if ($LASTEXITCODE -ne 0) { 
    Write-Error "Failed to setup database"
    exit $LASTEXITCODE 
}
Write-Host "Database setup complete." -ForegroundColor Green
Write-Host ""

# 2. Create Tables
Write-Host "Step 2: Creating Tables..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -d ADVENTUREWORKS_OLTP -f "$scriptDir\02_create_tables.sql"
if ($LASTEXITCODE -ne 0) { 
    Write-Error "Failed to create tables"
    exit $LASTEXITCODE 
}
Write-Host "Tables created successfully." -ForegroundColor Green
Write-Host ""

# 3. Upload Data
Write-Host "Step 3: Uploading Data Files to Stage..." -ForegroundColor Cyan
$putCommand = "PUT file://$($dataDir -replace '\\','/')/*.csv @ADVENTUREWORKS_OLTP.PUBLIC.ADVENTUREWORKS_OLTP_STAGE AUTO_COMPRESS=TRUE;"
snowsql -a $Account -u $Username -r $Role -w $Warehouse -d ADVENTUREWORKS_OLTP -s PUBLIC -q "$putCommand"
if ($LASTEXITCODE -ne 0) { 
    Write-Error "Failed to upload data files"
    exit $LASTEXITCODE 
}
Write-Host "Data files uploaded successfully." -ForegroundColor Green
Write-Host ""

# 4. Load Data
Write-Host "Step 4: Loading Data into Tables..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -d ADVENTUREWORKS_OLTP -f "$scriptDir\03_load_data.sql"
if ($LASTEXITCODE -ne 0) { 
    Write-Error "Failed to load data"
    exit $LASTEXITCODE 
}
Write-Host "Data loaded successfully." -ForegroundColor Green
Write-Host ""

# 5. Validate Data
Write-Host "Step 5: Validating Data..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -d ADVENTUREWORKS_OLTP -f "$scriptDir\04_validate_data.sql"
if ($LASTEXITCODE -ne 0) { 
    Write-Error "Data validation encountered issues"
    exit $LASTEXITCODE 
}
Write-Host ""

Write-Host "==========================================" -ForegroundColor Green
Write-Host "Deployment Complete!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Database: ADVENTUREWORKS_OLTP" -ForegroundColor White
Write-Host "Schemas: HUMANRESOURCES, PERSON, PRODUCTION, PURCHASING, SALES" -ForegroundColor White
Write-Host ""
Write-Host "To connect, use:" -ForegroundColor Yellow
Write-Host "  USE DATABASE ADVENTUREWORKS_OLTP;" -ForegroundColor White
Write-Host "  USE SCHEMA SALES;" -ForegroundColor White

