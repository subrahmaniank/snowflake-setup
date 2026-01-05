#!/bin/bash
# download_data.sh
# Downloads AdventureWorks Data Warehouse CSV data files from Microsoft's GitHub repository

BASE_URL="https://raw.githubusercontent.com/microsoft/sql-server-samples/master/samples/databases/adventure-works/data-warehouse-install-script/"

FILES=(
    "DatabaseLog.csv"
    "DimAccount.csv"
    "DimCurrency.csv"
    "DimCustomer.csv"
    "DimDate.csv"
    "DimDepartmentGroup.csv"
    "DimEmployee.csv"
    "DimGeography.csv"
    "DimOrganization.csv"
    "DimProduct.csv"
    "DimProductCategory.csv"
    "DimProductSubcategory.csv"
    "DimPromotion.csv"
    "DimReseller.csv"
    "DimSalesReason.csv"
    "DimSalesTerritory.csv"
    "DimScenario.csv"
    "FactAdditionalInternationalProductDescription.csv"
    "FactCallCenter.csv"
    "FactCurrencyRate.csv"
    "FactFinance.csv"
    "FactInternetSales.csv"
    "FactInternetSalesReason.csv"
    "FactProductInventory.csv"
    "FactResellerSales.csv"
    "FactSalesQuota.csv"
    "FactSurveyResponse.csv"
    "NewFactCurrencyRate.csv"
    "ProspectiveBuyer.csv"
)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$SCRIPT_DIR/data"

# Create data directory if it doesn't exist
if [ ! -d "$OUTPUT_DIR" ]; then
    mkdir -p "$OUTPUT_DIR"
    echo "Created data directory: $OUTPUT_DIR"
fi

echo "Downloading AdventureWorks DW data files..."
echo ""

for FILE in "${FILES[@]}"; do
    URL="${BASE_URL}${FILE}"
    OUTPUT_FILE="$OUTPUT_DIR/$FILE"
    echo "Downloading $FILE..."
    
    if command -v curl &> /dev/null; then
        curl -sL "$URL" -o "$OUTPUT_FILE"
    elif command -v wget &> /dev/null; then
        wget -q "$URL" -O "$OUTPUT_FILE"
    else
        echo "Error: Neither curl nor wget is available. Please install one of them."
        exit 1
    fi
    
    if [ $? -ne 0 ]; then
        echo "Warning: Failed to download $FILE"
    fi
done

echo ""
echo -e "\033[0;32mDownload complete. Files are in $OUTPUT_DIR folder.\033[0m"
