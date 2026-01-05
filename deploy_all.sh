#!/bin/bash
# deploy_all.sh
# Master deployment script for all Snowflake sample databases
# Deploys: AdventureWorks DW, AdventureWorks OLTP, DVD Rental, FSI Demo
#
# Usage: 
#   ./deploy_all.sh -a <account> -u <username> -p <password>
#   ./deploy_all.sh -a <account> -u <username> -p <password> -d "dvdrental,adventureworks_dw"

# Default values
ROLE="SYSADMIN"
WAREHOUSE="COMPUTE_WH"
DATABASES="all"

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
GRAY='\033[0;90m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# Parse arguments
while getopts "a:u:p:r:w:d:h" opt; do
    case $opt in
        a) ACCOUNT="$OPTARG" ;;
        u) USERNAME="$OPTARG" ;;
        p) PASSWORD="$OPTARG" ;;
        r) ROLE="$OPTARG" ;;
        w) WAREHOUSE="$OPTARG" ;;
        d) DATABASES="$OPTARG" ;;
        h)
            echo "Usage: $0 -a <account> -u <username> -p <password> [-r <role>] [-w <warehouse>] [-d <databases>]"
            echo ""
            echo "Options:"
            echo "  -a  Snowflake account identifier (e.g., ABC12345.us-east-1)"
            echo "  -u  Snowflake username"
            echo "  -p  Snowflake password"
            echo "  -r  Snowflake role (default: SYSADMIN)"
            echo "  -w  Snowflake warehouse (default: COMPUTE_WH)"
            echo "  -d  Comma-separated list of databases to deploy (default: all)"
            echo "      Available: adventureworks_dw, adventureworks_oltp, dvdrental, fsi_demo"
            exit 0
            ;;
        \?)
            echo "Invalid option: -$OPTARG" >&2
            exit 1
            ;;
    esac
done

# Validate required arguments
if [ -z "$ACCOUNT" ] || [ -z "$USERNAME" ] || [ -z "$PASSWORD" ]; then
    echo -e "${RED}Error: Account, Username, and Password are required.${NC}"
    echo "Usage: $0 -a <account> -u <username> -p <password>"
    exit 1
fi

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Available databases
declare -A DB_PATHS
declare -A DB_DISPLAY_NAMES
declare -A DB_NAMES

DB_PATHS["adventureworks_dw"]="$SCRIPT_DIR/adventureworks_dw"
DB_PATHS["adventureworks_oltp"]="$SCRIPT_DIR/adventureworks_oltp"
DB_PATHS["dvdrental"]="$SCRIPT_DIR/dvdrental"
DB_PATHS["fsi_demo"]="$SCRIPT_DIR/fsi_demo"

DB_DISPLAY_NAMES["adventureworks_dw"]="AdventureWorks Data Warehouse"
DB_DISPLAY_NAMES["adventureworks_oltp"]="AdventureWorks OLTP"
DB_DISPLAY_NAMES["dvdrental"]="DVD Rental (PostgreSQL)"
DB_DISPLAY_NAMES["fsi_demo"]="FSI Demo (Financial Services)"

DB_NAMES["adventureworks_dw"]="ADVENTUREWORKS_DW"
DB_NAMES["adventureworks_oltp"]="ADVENTUREWORKS_OLTP"
DB_NAMES["dvdrental"]="DVDRENTAL"
DB_NAMES["fsi_demo"]="FSI_DEMO"

# Determine which databases to deploy
if [ "$DATABASES" == "all" ]; then
    TARGET_DBS=("adventureworks_dw" "adventureworks_oltp" "dvdrental" "fsi_demo")
else
    IFS=',' read -ra TARGET_DBS <<< "$DATABASES"
    # Trim whitespace and convert to lowercase
    for i in "${!TARGET_DBS[@]}"; do
        TARGET_DBS[$i]=$(echo "${TARGET_DBS[$i]}" | tr '[:upper:]' '[:lower:]' | xargs)
    done
    
    # Validate database names
    for db in "${TARGET_DBS[@]}"; do
        if [ -z "${DB_PATHS[$db]}" ]; then
            echo -e "${RED}Unknown database: $db${NC}"
            echo -e "${YELLOW}Available databases: adventureworks_dw, adventureworks_oltp, dvdrental, fsi_demo${NC}"
            exit 1
        fi
    done
fi

# Set password as environment variable for SnowSQL
export SNOWSQL_PWD="$PASSWORD"

# Check if SnowSQL is available
if ! command -v snowsql &> /dev/null; then
    echo -e "${RED}SnowSQL is not found in PATH. Please ensure it is installed and added to your PATH.${NC}"
    exit 1
fi

# Display banner
echo ""
echo -e "${CYAN}======================================================================${NC}"
echo -e "${CYAN}         Snowflake Sample Databases - Master Deployer                 ${NC}"
echo -e "${CYAN}======================================================================${NC}"
echo ""
echo -e "${WHITE}  Account:   $ACCOUNT${NC}"
echo -e "${WHITE}  Username:  $USERNAME${NC}"
echo -e "${WHITE}  Role:      $ROLE${NC}"
echo -e "${WHITE}  Warehouse: $WAREHOUSE${NC}"
echo ""
echo -e "${WHITE}  Databases to deploy:${NC}"
for db in "${TARGET_DBS[@]}"; do
    echo -e "${GRAY}    - ${DB_DISPLAY_NAMES[$db]}${NC}"
done
echo ""
echo -e "${GRAY}======================================================================${NC}"

# Track results
declare -A RESULTS
declare -A DURATIONS
START_TIME=$(date +%s)

# Deploy each database
for db in "${TARGET_DBS[@]}"; do
    DB_PATH="${DB_PATHS[$db]}"
    DISPLAY_NAME="${DB_DISPLAY_NAMES[$db]}"
    DEPLOY_SCRIPT="$DB_PATH/deploy.sh"
    
    echo ""
    echo -e "${MAGENTA}----------------------------------------------------------------------${NC}"
    echo -e "${MAGENTA}  Deploying: $DISPLAY_NAME${NC}"
    echo -e "${MAGENTA}----------------------------------------------------------------------${NC}"
    echo ""
    
    # Check if deploy script exists
    if [ ! -f "$DEPLOY_SCRIPT" ]; then
        echo -e "${YELLOW}Warning: Deploy script not found: $DEPLOY_SCRIPT${NC}"
        RESULTS[$db]="SKIPPED"
        continue
    fi
    
    # Check if data folder exists, run download if not
    DATA_DIR="$DB_PATH/data"
    if [ ! -d "$DATA_DIR" ]; then
        echo -e "${YELLOW}  Data folder not found. Downloading data files...${NC}"
        DOWNLOAD_SCRIPT="$DB_PATH/download_data.sh"
        if [ -f "$DOWNLOAD_SCRIPT" ]; then
            pushd "$DB_PATH" > /dev/null
            chmod +x "$DOWNLOAD_SCRIPT"
            bash "$DOWNLOAD_SCRIPT"
            popd > /dev/null
        else
            echo -e "${YELLOW}Warning: Download script not found: $DOWNLOAD_SCRIPT${NC}"
            RESULTS[$db]="SKIPPED"
            continue
        fi
    fi
    
    # Execute deploy script
    DB_START_TIME=$(date +%s)
    pushd "$DB_PATH" > /dev/null
    chmod +x "$DEPLOY_SCRIPT"
    bash "$DEPLOY_SCRIPT" -a "$ACCOUNT" -u "$USERNAME" -r "$ROLE" -w "$WAREHOUSE"
    EXIT_CODE=$?
    popd > /dev/null
    
    DB_END_TIME=$(date +%s)
    DURATION=$((DB_END_TIME - DB_START_TIME))
    DURATION_STR=$(printf "%02d:%02d" $((DURATION / 60)) $((DURATION % 60)))
    DURATIONS[$db]="$DURATION_STR"
    
    if [ $EXIT_CODE -eq 0 ]; then
        RESULTS[$db]="SUCCESS"
        echo ""
        echo -e "${GREEN}  [OK] $DISPLAY_NAME deployed successfully ($DURATION_STR)${NC}"
    else
        RESULTS[$db]="FAILED"
        echo ""
        echo -e "${RED}  [FAIL] $DISPLAY_NAME deployment failed (exit code: $EXIT_CODE)${NC}"
    fi
done

# Clear password from environment
unset SNOWSQL_PWD

# Summary
END_TIME=$(date +%s)
TOTAL_DURATION=$((END_TIME - START_TIME))
TOTAL_DURATION_STR=$(printf "%02d:%02d" $((TOTAL_DURATION / 60)) $((TOTAL_DURATION % 60)))

SUCCESS_COUNT=0
FAILED_COUNT=0
SKIPPED_COUNT=0

for db in "${TARGET_DBS[@]}"; do
    case "${RESULTS[$db]}" in
        "SUCCESS") ((SUCCESS_COUNT++)) ;;
        "FAILED"|"ERROR") ((FAILED_COUNT++)) ;;
        "SKIPPED") ((SKIPPED_COUNT++)) ;;
    esac
done

echo ""
echo -e "${GRAY}======================================================================${NC}"
echo ""
echo -e "${CYAN}======================================================================${NC}"
echo -e "${CYAN}                       DEPLOYMENT SUMMARY                             ${NC}"
echo -e "${CYAN}======================================================================${NC}"
echo ""

# Results table
echo -e "${WHITE}  Database                          Status      Duration${NC}"
echo -e "${GRAY}  ---------------------------------------------------------${NC}"

for db in "${TARGET_DBS[@]}"; do
    DISPLAY_NAME="${DB_DISPLAY_NAMES[$db]}"
    STATUS="${RESULTS[$db]}"
    DURATION="${DURATIONS[$db]:-"-"}"
    
    # Pad display name to 32 characters
    PADDED_NAME=$(printf "%-32s" "$DISPLAY_NAME")
    PADDED_STATUS=$(printf "%-10s" "$STATUS")
    
    case "$STATUS" in
        "SUCCESS") STATUS_COLOR="${GREEN}" ;;
        "FAILED"|"ERROR") STATUS_COLOR="${RED}" ;;
        "SKIPPED") STATUS_COLOR="${YELLOW}" ;;
        *) STATUS_COLOR="${WHITE}" ;;
    esac
    
    echo -e "  ${WHITE}$PADDED_NAME${NC}${STATUS_COLOR}$PADDED_STATUS${NC}${GRAY}$DURATION${NC}"
done

echo ""
echo -e "${GRAY}  ---------------------------------------------------------${NC}"
echo -e "${WHITE}  Total: $SUCCESS_COUNT succeeded, $FAILED_COUNT failed, $SKIPPED_COUNT skipped${NC}"
echo -e "${WHITE}  Total Duration: $TOTAL_DURATION_STR${NC}"
echo ""

# Connection info
if [ $SUCCESS_COUNT -gt 0 ]; then
    echo -e "${YELLOW}  To connect to a database, use SnowSQL:${NC}"
    echo -e "${GRAY}    snowsql -a $ACCOUNT -u $USERNAME -d <DATABASE_NAME>${NC}"
    echo ""
    echo -e "${YELLOW}  Available databases:${NC}"
    for db in "${TARGET_DBS[@]}"; do
        if [ "${RESULTS[$db]}" == "SUCCESS" ]; then
            echo -e "${GRAY}    - ${DB_NAMES[$db]}${NC}"
        fi
    done
    echo ""
fi

# Exit with appropriate code
if [ $FAILED_COUNT -gt 0 ]; then
    exit 1
else
    exit 0
fi
