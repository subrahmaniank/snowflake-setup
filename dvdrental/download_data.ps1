# download_data.ps1
# Downloads DVD Rental data files from GitHub repository
# Source: https://github.com/ajgreyling/dvdrental

$baseUrl = "https://raw.githubusercontent.com/ajgreyling/dvdrental/master/"

# Mapping from original .dat files to descriptive .csv names
$fileMappings = @{
    "2163.dat" = "actor.csv"
    "2165.dat" = "category.csv"
    "2167.dat" = "film.csv"
    "2168.dat" = "film_actor.csv"
    "2169.dat" = "film_category.csv"
    "2171.dat" = "address.csv"
    "2173.dat" = "city.csv"
    "2175.dat" = "country.csv"
    "2177.dat" = "customer.csv"
    "2179.dat" = "inventory.csv"
    "2181.dat" = "language.csv"
    "2183.dat" = "payment.csv"
    "2185.dat" = "rental.csv"
    "2187.dat" = "staff.csv"
    "2189.dat" = "store.csv"
}

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$outputDir = Join-Path $scriptDir "data"

# Create data directory if it doesn't exist
if (!(Test-Path -Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir | Out-Null
    Write-Host "Created data directory: $outputDir"
}

Write-Host "Downloading DVD Rental data files..."
Write-Host ""

foreach ($mapping in $fileMappings.GetEnumerator()) {
    $sourceFile = $mapping.Key
    $targetFile = $mapping.Value
    $url = $baseUrl + $sourceFile
    $outputFile = Join-Path $outputDir $targetFile
    
    Write-Host "Downloading $sourceFile -> $targetFile..."
    try {
        Invoke-WebRequest -Uri $url -OutFile $outputFile
    } catch {
        Write-Warning "Failed to download $sourceFile : $_"
    }
}

Write-Host ""
Write-Host "Cleaning up PostgreSQL COPY terminators..."

# Remove PostgreSQL COPY terminators (\.) from each file
$files = Get-ChildItem $outputDir -Filter "*.csv"
foreach ($file in $files) {
    $lines = Get-Content $file.FullName -Encoding UTF8
    $cleanLines = $lines | Where-Object { $_ -ne '\.' -and $_.Trim() -ne '' }
    Set-Content -Path $file.FullName -Value ($cleanLines -join "`n") -NoNewline -Encoding UTF8
}

Write-Host "Download complete. Files are in $outputDir folder." -ForegroundColor Green

# Display file listing
Write-Host ""
Write-Host "Downloaded files:"
Get-ChildItem $outputDir | Format-Table Name, @{Name="Size(KB)";Expression={[math]::Round($_.Length/1KB,1)}}, @{Name="Rows";Expression={(Get-Content $_.FullName -Encoding UTF8).Count}} -AutoSize

