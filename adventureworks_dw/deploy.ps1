# deploy.ps1
# Automates the deployment of AdventureWorksDW to Snowflake using SnowSQL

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

# 1. Setup Database
Write-Host "Step 1: Setting up Database..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -f "$scriptDir\01_setup_database.sql"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# 2. Upload Data
Write-Host "Step 2: Uploading Data Files..." -ForegroundColor Cyan
# We use a temporary SQL file to run the PUT command because PUT is a client-side command
$putCommand = "PUT file://$($dataDir -replace '\\','/')/*.csv @ADVENTUREWORKS_DW.PUBLIC.ADVENTUREWORKS_STAGE AUTO_COMPRESS=TRUE;"
snowsql -a $Account -u $Username -r $Role -w $Warehouse -d ADVENTUREWORKS_DW -s PUBLIC -q "$putCommand"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# 3. Create Tables
Write-Host "Step 3: Creating Tables..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -d ADVENTUREWORKS_DW -s PUBLIC -f "$scriptDir\02_create_tables.sql"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# 4. Load Data
Write-Host "Step 4: Loading Data into Tables..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -d ADVENTUREWORKS_DW -s PUBLIC -f "$scriptDir\03_load_data.sql"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# 5. Validate Data
Write-Host "Step 5: Validating Data..." -ForegroundColor Cyan
snowsql -a $Account -u $Username -r $Role -w $Warehouse -d ADVENTUREWORKS_DW -s PUBLIC -f "$scriptDir\04_validate_data.sql"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "Deployment Complete!" -ForegroundColor Green
