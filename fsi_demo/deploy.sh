#!/bin/bash
# deploy.sh
# Automated deployment script for FSI Demo database to Snowflake
# Usage: ./deploy.sh -a <account> -u <username>

# Default values
ROLE="SYSADMIN"
WAREHOUSE="COMPUTE_WH"

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Parse arguments
while getopts "a:u:r:w:h" opt; do
    case $opt in
        a) ACCOUNT="$OPTARG" ;;
        u) USERNAME="$OPTARG" ;;
        r) ROLE="$OPTARG" ;;
        w) WAREHOUSE="$OPTARG" ;;
        h)
            echo "Usage: $0 -a <account> -u <username> [-r <role>] [-w <warehouse>]"
            exit 0
            ;;
        \?)
            echo "Invalid option: -$OPTARG" >&2
            exit 1
            ;;
    esac
done

# Validate required arguments
if [ -z "$ACCOUNT" ] || [ -z "$USERNAME" ]; then
    echo -e "${RED}Error: Account and Username are required.${NC}"
    echo "Usage: $0 -a <account> -u <username>"
    exit 1
fi

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_DIR="$SCRIPT_DIR/data"

echo "=========================================="
echo "FSI Demo Snowflake Deployment"
echo "=========================================="
echo ""

# Check if data folder exists
if [ ! -d "$DATA_DIR" ]; then
    echo -e "${RED}Data folder not found at $DATA_DIR${NC}"
    echo "Please ensure the data folder exists with CSV files."
    exit 1
fi

# 1. Setup Database
echo -e "${CYAN}Step 1: Setting up Database and Schema...${NC}"
snowsql -a "$ACCOUNT" -u "$USERNAME" -r "$ROLE" -w "$WAREHOUSE" -f "$SCRIPT_DIR/01_setup_database.sql"
if [ $? -ne 0 ]; then
    echo -e "${RED}Failed to setup database${NC}"
    exit $?
fi
echo -e "${GREEN}Database setup complete.${NC}"
echo ""

# 2. Create Tables
echo -e "${CYAN}Step 2: Creating Tables...${NC}"
snowsql -a "$ACCOUNT" -u "$USERNAME" -r "$ROLE" -w "$WAREHOUSE" -d FSI_DEMO -f "$SCRIPT_DIR/02_create_tables.sql"
if [ $? -ne 0 ]; then
    echo -e "${RED}Failed to create tables${NC}"
    exit $?
fi
echo -e "${GREEN}Tables created successfully.${NC}"
echo ""

# 3. Upload Data
echo -e "${CYAN}Step 3: Uploading Data Files to Stage...${NC}"
CSV_COUNT=$(find "$DATA_DIR" -name "*.csv" 2>/dev/null | wc -l)
if [ "$CSV_COUNT" -eq 0 ]; then
    echo -e "${YELLOW}Warning: No CSV files found in data folder. Skipping data upload.${NC}"
else
    PUT_COMMAND="PUT file://$DATA_DIR/*.csv @FSI_DEMO.PUBLIC.FSI_DEMO_STAGE AUTO_COMPRESS=TRUE;"
    snowsql -a "$ACCOUNT" -u "$USERNAME" -r "$ROLE" -w "$WAREHOUSE" -d FSI_DEMO -s PUBLIC -q "$PUT_COMMAND"
    if [ $? -ne 0 ]; then
        echo -e "${RED}Failed to upload data files${NC}"
        exit $?
    fi
    echo -e "${GREEN}Data files uploaded successfully.${NC}"
fi
echo ""

# 4. Load Data
echo -e "${CYAN}Step 4: Loading Data into Tables...${NC}"
snowsql -a "$ACCOUNT" -u "$USERNAME" -r "$ROLE" -w "$WAREHOUSE" -d FSI_DEMO -f "$SCRIPT_DIR/03_load_data.sql"
if [ $? -ne 0 ]; then
    echo -e "${RED}Failed to load data${NC}"
    exit $?
fi
echo -e "${GREEN}Data loaded successfully.${NC}"
echo ""

# 5. Validate Data
echo -e "${CYAN}Step 5: Validating Data...${NC}"
snowsql -a "$ACCOUNT" -u "$USERNAME" -r "$ROLE" -w "$WAREHOUSE" -d FSI_DEMO -f "$SCRIPT_DIR/04_validate_data.sql"
echo -e "${GREEN}Validation complete.${NC}"
echo ""

echo "=========================================="
echo "Deployment Complete!"
echo "=========================================="
