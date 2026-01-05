# download_data.ps1
# Placeholder script for downloading FSI Demo data
# Update this script with the actual data source location

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$dataDir = Join-Path $scriptDir "data"

Write-Host "=========================================="
Write-Host "FSI Demo Data Download"
Write-Host "=========================================="
Write-Host ""

# Create data directory if it doesn't exist
if (!(Test-Path -Path $dataDir)) {
    New-Item -ItemType Directory -Path $dataDir -Force | Out-Null
    Write-Host "Created data directory: $dataDir" -ForegroundColor Green
}

Write-Host ""
Write-Host "Expected CSV files for FSI Demo:" -ForegroundColor Yellow
Write-Host "  - asset_info.csv"
Write-Host "  - pricing_info.csv"
Write-Host "  - historic_pricing_info.csv"
Write-Host "  - account_info.csv"
Write-Host "  - portfolio.csv"
Write-Host "  - portfolio_asset_map.csv"
Write-Host "  - transaction_info.csv"
Write-Host "  - generated_name_info.csv"
Write-Host ""
Write-Host "Please place your CSV data files in: $dataDir" -ForegroundColor Cyan
Write-Host ""

# Check which files exist
$expectedFiles = @(
    "asset_info.csv",
    "pricing_info.csv", 
    "historic_pricing_info.csv",
    "account_info.csv",
    "portfolio.csv",
    "portfolio_asset_map.csv",
    "transaction_info.csv",
    "generated_name_info.csv"
)

$existingFiles = 0
foreach ($file in $expectedFiles) {
    $filePath = Join-Path $dataDir $file
    if (Test-Path $filePath) {
        Write-Host "[EXISTS] $file" -ForegroundColor Green
        $existingFiles++
    } else {
        Write-Host "[MISSING] $file" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Status: $existingFiles of $($expectedFiles.Count) files found." -ForegroundColor $(if ($existingFiles -eq $expectedFiles.Count) { "Green" } else { "Yellow" })
Write-Host ""
