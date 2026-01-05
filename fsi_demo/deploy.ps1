# deploy.ps1
# Automated deployment script for FSI Demo database to Snowflake
# Usage: .\deploy.ps1 -Account <account> -Username <username>

param(
    [Parameter(Mandatory=$true)]
    [string]$Account,
    
    [Parameter(Mandatory=$true)]
    [string]$Username,
    
    [string]$Role = "SYSADMIN",
    [string]$Warehouse = "COMPUTE_WH"
)

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$dataDir = Join-Path $scriptDir "data"

Write-Host "=========================================="
Write-Host "FSI Demo Snowflake Deployment"
Write-Host "=========================================="
Write-Host ""

# Check if data folder exists
if (!(Test-Path -Path $dataDir)) {
    Write-Error "Data folder not found at $dataDir"
    Write-Host "Please ensure the data folder exists with CSV files."
    exit 1
}

# 1. Setup Database
Write-Host "Step 1: Setting up Database and Schema..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -f "$scriptDir\01_setup_database.sql"
if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to setup database"
    exit $LASTEXITCODE
}
Write-Host "Database setup complete." -ForegroundColor Green
Write-Host ""

# 2. Create Tables
Write-Host "Step 2: Creating Tables..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -d FSI_DEMO -f "$scriptDir\02_create_tables.sql"
if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to create tables"
    exit $LASTEXITCODE
}
Write-Host "Tables created successfully." -ForegroundColor Green
Write-Host ""

# 3. Upload Data
Write-Host "Step 3: Uploading Data Files to Stage..." -ForegroundColor Cyan
$csvFiles = Get-ChildItem -Path $dataDir -Filter "*.csv"
if ($csvFiles.Count -eq 0) {
    Write-Warning "No CSV files found in data folder. Skipping data upload."
} else {
    $putCommand = "PUT file://$($dataDir -replace '\\','/')/*.csv @FSI_DEMO.PUBLIC.FSI_DEMO_STAGE AUTO_COMPRESS=TRUE;"
    snowsql -a $Account -u $Username -r $Role -w $Warehouse -d FSI_DEMO -s PUBLIC -q "$putCommand"
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to upload data files"
        exit $LASTEXITCODE
    }
    Write-Host "Data files uploaded successfully." -ForegroundColor Green
}
Write-Host ""

# 4. Load Data
Write-Host "Step 4: Loading Data into Tables..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -d FSI_DEMO -f "$scriptDir\03_load_data.sql"
if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to load data"
    exit $LASTEXITCODE
}
Write-Host "Data loaded successfully." -ForegroundColor Green
Write-Host ""

# 5. Validate Data
Write-Host "Step 5: Validating Data..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -d FSI_DEMO -f "$scriptDir\04_validate_data.sql"
Write-Host "Validation complete." -ForegroundColor Green
Write-Host ""

Write-Host "=========================================="
Write-Host "Deployment Complete!"
Write-Host "=========================================="
