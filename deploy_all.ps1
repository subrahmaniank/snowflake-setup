# deploy_all.ps1
# Master deployment script for all Snowflake sample databases
# Deploys: AdventureWorks DW, AdventureWorks OLTP, DVD Rental, FSI Demo
#
# Usage: 
#   .\deploy_all.ps1 -Account <account> -Username <username> -Password <password>
#   .\deploy_all.ps1 -Account <account> -Username <username> -Password <password> -Databases "dvdrental,adventureworks_dw"

param(
    [Parameter(Mandatory=$true, HelpMessage="Snowflake account identifier (e.g., ABC12345.us-east-1)")]
    [string]$Account,
    
    [Parameter(Mandatory=$true, HelpMessage="Snowflake username")]
    [string]$Username,
    
    [Parameter(Mandatory=$true, HelpMessage="Snowflake password")]
    [string]$Password,
    
    [Parameter(Mandatory=$false, HelpMessage="Snowflake role (default: SYSADMIN)")]
    [string]$Role = "SYSADMIN",
    
    [Parameter(Mandatory=$false, HelpMessage="Snowflake warehouse (default: COMPUTE_WH)")]
    [string]$Warehouse = "COMPUTE_WH",
    
    [Parameter(Mandatory=$false, HelpMessage="Comma-separated list of databases to deploy (default: all)")]
    [string]$Databases = "all"
)

# Script directory
$scriptDir = $PSScriptRoot

# Available databases
$availableDatabases = @{
    "adventureworks_dw"   = @{
        Path        = Join-Path $scriptDir "adventureworks_dw"
        DisplayName = "AdventureWorks Data Warehouse"
        Database    = "ADVENTUREWORKS_DW"
    }
    "adventureworks_oltp" = @{
        Path        = Join-Path $scriptDir "adventureworks_oltp"
        DisplayName = "AdventureWorks OLTP"
        Database    = "ADVENTUREWORKS_OLTP"
    }
    "dvdrental"           = @{
        Path        = Join-Path $scriptDir "dvdrental"
        DisplayName = "DVD Rental (PostgreSQL)"
        Database    = "DVDRENTAL"
    }
    "fsi_demo"            = @{
        Path        = Join-Path $scriptDir "fsi_demo"
        DisplayName = "FSI Demo (Financial Services)"
        Database    = "FSI_DEMO"
    }
}

# Determine which databases to deploy
if ($Databases -eq "all") {
    $targetDatabases = $availableDatabases.Keys | Sort-Object
} else {
    $targetDatabases = $Databases.Split(",") | ForEach-Object { $_.Trim().ToLower() }
    
    # Validate database names
    foreach ($db in $targetDatabases) {
        if (-not $availableDatabases.ContainsKey($db)) {
            Write-Error "Unknown database: $db"
            Write-Host "Available databases: $($availableDatabases.Keys -join ', ')" -ForegroundColor Yellow
            exit 1
        }
    }
}

# Set password as environment variable for SnowSQL
$env:SNOWSQL_PWD = $Password

# Check if SnowSQL is available
if (!(Get-Command snowsql -ErrorAction SilentlyContinue)) {
    Write-Error "SnowSQL is not found in PATH. Please ensure it is installed and added to your PATH."
    exit 1
}

# Display banner
Write-Host ""
Write-Host "======================================================================" -ForegroundColor Cyan
Write-Host "         Snowflake Sample Databases - Master Deployer                 " -ForegroundColor Cyan
Write-Host "======================================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Account:   $Account" -ForegroundColor White
Write-Host "  Username:  $Username" -ForegroundColor White
Write-Host "  Role:      $Role" -ForegroundColor White
Write-Host "  Warehouse: $Warehouse" -ForegroundColor White
Write-Host ""
Write-Host "  Databases to deploy:" -ForegroundColor White
foreach ($db in $targetDatabases) {
    Write-Host "    - $($availableDatabases[$db].DisplayName)" -ForegroundColor Gray
}
Write-Host ""
Write-Host "======================================================================" -ForegroundColor DarkGray

# Track results
$results = @{}
$startTime = Get-Date

# Deploy each database
foreach ($db in $targetDatabases) {
    $dbInfo = $availableDatabases[$db]
    $deployScript = Join-Path $dbInfo.Path "deploy.ps1"
    
    Write-Host ""
    Write-Host "----------------------------------------------------------------------" -ForegroundColor Magenta
    Write-Host "  Deploying: $($dbInfo.DisplayName)" -ForegroundColor Magenta
    Write-Host "----------------------------------------------------------------------" -ForegroundColor Magenta
    Write-Host ""
    
    # Check if deploy script exists
    if (!(Test-Path -Path $deployScript)) {
        Write-Warning "Deploy script not found: $deployScript"
        $results[$db] = @{ Status = "SKIPPED"; Message = "Deploy script not found" }
        continue
    }
    
    # Check if data folder exists, run download if not
    $dataDir = Join-Path $dbInfo.Path "data"
    if (!(Test-Path -Path $dataDir)) {
        Write-Host "  Data folder not found. Downloading data files..." -ForegroundColor Yellow
        $downloadScript = Join-Path $dbInfo.Path "download_data.ps1"
        if (Test-Path -Path $downloadScript) {
            Push-Location $dbInfo.Path
            & $downloadScript
            Pop-Location
        } else {
            Write-Warning "Download script not found: $downloadScript"
            $results[$db] = @{ Status = "SKIPPED"; Message = "Data files missing and no download script" }
            continue
        }
    }
    
    # Execute deploy script
    $dbStartTime = Get-Date
    try {
        Push-Location $dbInfo.Path
        & $deployScript -Account $Account -Username $Username -Role $Role -Warehouse $Warehouse
        $exitCode = $LASTEXITCODE
        Pop-Location
        
        if ($exitCode -eq 0) {
            $duration = (Get-Date) - $dbStartTime
            $durationStr = "{0:d2}:{1:d2}" -f [int]$duration.TotalMinutes, $duration.Seconds
            $results[$db] = @{ 
                Status   = "SUCCESS"
                Duration = $durationStr
            }
            Write-Host ""
            Write-Host "  [OK] $($dbInfo.DisplayName) deployed successfully ($durationStr)" -ForegroundColor Green
        } else {
            $results[$db] = @{ 
                Status  = "FAILED"
                Message = "Exit code: $exitCode"
            }
            Write-Host ""
            Write-Host "  [FAIL] $($dbInfo.DisplayName) deployment failed (exit code: $exitCode)" -ForegroundColor Red
        }
    } catch {
        Pop-Location
        $results[$db] = @{ 
            Status  = "ERROR"
            Message = $_.Exception.Message
        }
        Write-Host ""
        Write-Host "  [ERROR] $($dbInfo.DisplayName) deployment error: $_" -ForegroundColor Red
    }
}

# Clear password from environment
$env:SNOWSQL_PWD = $null

# Summary
$totalDuration = (Get-Date) - $startTime
$successCount = ($results.Values | Where-Object { $_.Status -eq "SUCCESS" }).Count
$failedCount = ($results.Values | Where-Object { $_.Status -eq "FAILED" -or $_.Status -eq "ERROR" }).Count
$skippedCount = ($results.Values | Where-Object { $_.Status -eq "SKIPPED" }).Count

Write-Host ""
Write-Host "======================================================================" -ForegroundColor DarkGray
Write-Host ""
Write-Host "======================================================================" -ForegroundColor Cyan
Write-Host "                       DEPLOYMENT SUMMARY                             " -ForegroundColor Cyan
Write-Host "======================================================================" -ForegroundColor Cyan
Write-Host ""

# Results table
Write-Host "  Database                          Status      Duration" -ForegroundColor White
Write-Host "  ---------------------------------------------------------" -ForegroundColor DarkGray

foreach ($db in $targetDatabases) {
    $dbInfo = $availableDatabases[$db]
    $result = $results[$db]
    
    $statusColor = switch ($result.Status) {
        "SUCCESS" { "Green" }
        "FAILED"  { "Red" }
        "ERROR"   { "Red" }
        "SKIPPED" { "Yellow" }
        default   { "White" }
    }
    
    $duration = if ($result.Duration) { $result.Duration } else { "-" }
    $displayName = $dbInfo.DisplayName.PadRight(32)
    $statusText = $result.Status.PadRight(10)
    
    Write-Host "  $displayName" -NoNewline -ForegroundColor White
    Write-Host "$statusText" -NoNewline -ForegroundColor $statusColor
    Write-Host "$duration" -ForegroundColor Gray
}

Write-Host ""
Write-Host "  ---------------------------------------------------------" -ForegroundColor DarkGray
Write-Host "  Total: $successCount succeeded, $failedCount failed, $skippedCount skipped" -ForegroundColor White
$totalDurationStr = "{0:d2}:{1:d2}" -f [int]$totalDuration.TotalMinutes, $totalDuration.Seconds
Write-Host "  Total Duration: $totalDurationStr" -ForegroundColor White
Write-Host ""

# Connection info
if ($successCount -gt 0) {
    Write-Host "  To connect to a database, use SnowSQL:" -ForegroundColor Yellow
    Write-Host "    snowsql -a $Account -u $Username -d <DATABASE_NAME>" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  Available databases:" -ForegroundColor Yellow
    foreach ($db in $targetDatabases) {
        if ($results[$db].Status -eq "SUCCESS") {
            Write-Host "    - $($availableDatabases[$db].Database)" -ForegroundColor Gray
        }
    }
    Write-Host ""
}

# Exit with appropriate code
if ($failedCount -gt 0) {
    exit 1
} else {
    exit 0
}
