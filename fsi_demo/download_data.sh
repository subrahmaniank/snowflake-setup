#!/bin/bash
# download_data.sh
# Placeholder script for downloading FSI Demo data
# Update this script with the actual data source location

# Color codes
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_DIR="$SCRIPT_DIR/data"

echo "=========================================="
echo "FSI Demo Data Download"
echo "=========================================="
echo ""

# Create data directory if it doesn't exist
if [ ! -d "$DATA_DIR" ]; then
    mkdir -p "$DATA_DIR"
    echo -e "${GREEN}Created data directory: $DATA_DIR${NC}"
fi

echo ""
echo -e "${YELLOW}Expected CSV files for FSI Demo:${NC}"
echo "  - asset_info.csv"
echo "  - pricing_info.csv"
echo "  - historic_pricing_info.csv"
echo "  - account_info.csv"
echo "  - portfolio.csv"
echo "  - portfolio_asset_map.csv"
echo "  - transaction_info.csv"
echo "  - generated_name_info.csv"
echo ""
echo -e "${CYAN}Please place your CSV data files in: $DATA_DIR${NC}"
echo ""

# Expected files
EXPECTED_FILES=(
    "asset_info.csv"
    "pricing_info.csv"
    "historic_pricing_info.csv"
    "account_info.csv"
    "portfolio.csv"
    "portfolio_asset_map.csv"
    "transaction_info.csv"
    "generated_name_info.csv"
)

# Check which files exist
EXISTING_COUNT=0
for FILE in "${EXPECTED_FILES[@]}"; do
    FILE_PATH="$DATA_DIR/$FILE"
    if [ -f "$FILE_PATH" ]; then
        echo -e "${GREEN}[EXISTS]${NC} $FILE"
        ((EXISTING_COUNT++))
    else
        echo -e "${RED}[MISSING]${NC} $FILE"
    fi
done

TOTAL_FILES=${#EXPECTED_FILES[@]}
echo ""
if [ $EXISTING_COUNT -eq $TOTAL_FILES ]; then
    echo -e "${GREEN}Status: $EXISTING_COUNT of $TOTAL_FILES files found.${NC}"
else
    echo -e "${YELLOW}Status: $EXISTING_COUNT of $TOTAL_FILES files found.${NC}"
fi
echo ""
