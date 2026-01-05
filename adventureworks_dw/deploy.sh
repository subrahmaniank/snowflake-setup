#!/bin/bash
# deploy.sh
# Automates the deployment of AdventureWorksDW to Snowflake using SnowSQL

# Default values
ROLE="SYSADMIN"
WAREHOUSE="COMPUTE_WH"

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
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

# Check if SnowSQL is available
if ! command -v snowsql &> /dev/null; then
    echo -e "${RED}SnowSQL is not found in PATH. Please ensure it is installed and added to your PATH.${NC}"
    exit 1
fi

# 1. Setup Database
echo -e "${CYAN}Step 1: Setting up Database...${NC}"
snowsql -a "$ACCOUNT" -u "$USERNAME" -r "$ROLE" -w "$WAREHOUSE" -f "$SCRIPT_DIR/01_setup_database.sql"
if [ $? -ne 0 ]; then exit $?; fi

# 2. Upload Data
echo -e "${CYAN}Step 2: Uploading Data Files...${NC}"
PUT_COMMAND="PUT file://$DATA_DIR/*.csv @ADVENTUREWORKS_DW.PUBLIC.ADVENTUREWORKS_STAGE AUTO_COMPRESS=TRUE;"
snowsql -a "$ACCOUNT" -u "$USERNAME" -r "$ROLE" -w "$WAREHOUSE" -d ADVENTUREWORKS_DW -s PUBLIC -q "$PUT_COMMAND"
if [ $? -ne 0 ]; then exit $?; fi

# 3. Create Tables
echo -e "${CYAN}Step 3: Creating Tables...${NC}"
snowsql -a "$ACCOUNT" -u "$USERNAME" -r "$ROLE" -w "$WAREHOUSE" -d ADVENTUREWORKS_DW -s PUBLIC -f "$SCRIPT_DIR/02_create_tables.sql"
if [ $? -ne 0 ]; then exit $?; fi

# 4. Load Data
echo -e "${CYAN}Step 4: Loading Data into Tables...${NC}"
snowsql -a "$ACCOUNT" -u "$USERNAME" -r "$ROLE" -w "$WAREHOUSE" -d ADVENTUREWORKS_DW -s PUBLIC -f "$SCRIPT_DIR/03_load_data.sql"
if [ $? -ne 0 ]; then exit $?; fi

# 5. Validate Data
echo -e "${CYAN}Step 5: Validating Data...${NC}"
snowsql -a "$ACCOUNT" -u "$USERNAME" -r "$ROLE" -w "$WAREHOUSE" -d ADVENTUREWORKS_DW -s PUBLIC -f "$SCRIPT_DIR/04_validate_data.sql"
if [ $? -ne 0 ]; then exit $?; fi

echo -e "${GREEN}Deployment Complete!${NC}"
