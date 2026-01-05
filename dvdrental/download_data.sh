#!/bin/bash
# download_data.sh
# Downloads DVD Rental data files from GitHub repository
# Source: https://github.com/ajgreyling/dvdrental

BASE_URL="https://raw.githubusercontent.com/ajgreyling/dvdrental/master/"

# Mapping from original .dat files to descriptive .csv names
declare -A FILE_MAPPINGS
FILE_MAPPINGS["2163.dat"]="actor.csv"
FILE_MAPPINGS["2165.dat"]="category.csv"
FILE_MAPPINGS["2167.dat"]="film.csv"
FILE_MAPPINGS["2168.dat"]="film_actor.csv"
FILE_MAPPINGS["2169.dat"]="film_category.csv"
FILE_MAPPINGS["2171.dat"]="address.csv"
FILE_MAPPINGS["2173.dat"]="city.csv"
FILE_MAPPINGS["2175.dat"]="country.csv"
FILE_MAPPINGS["2177.dat"]="customer.csv"
FILE_MAPPINGS["2179.dat"]="inventory.csv"
FILE_MAPPINGS["2181.dat"]="language.csv"
FILE_MAPPINGS["2183.dat"]="payment.csv"
FILE_MAPPINGS["2185.dat"]="rental.csv"
FILE_MAPPINGS["2187.dat"]="staff.csv"
FILE_MAPPINGS["2189.dat"]="store.csv"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$SCRIPT_DIR/data"

# Create data directory if it doesn't exist
if [ ! -d "$OUTPUT_DIR" ]; then
    mkdir -p "$OUTPUT_DIR"
    echo "Created data directory: $OUTPUT_DIR"
fi

echo "Downloading DVD Rental data files..."
echo ""

for SOURCE_FILE in "${!FILE_MAPPINGS[@]}"; do
    TARGET_FILE="${FILE_MAPPINGS[$SOURCE_FILE]}"
    URL="${BASE_URL}${SOURCE_FILE}"
    OUTPUT_FILE="$OUTPUT_DIR/$TARGET_FILE"
    
    echo "Downloading $SOURCE_FILE -> $TARGET_FILE..."
    
    if command -v curl &> /dev/null; then
        curl -sL "$URL" -o "$OUTPUT_FILE"
    elif command -v wget &> /dev/null; then
        wget -q "$URL" -O "$OUTPUT_FILE"
    else
        echo "Error: Neither curl nor wget is available. Please install one of them."
        exit 1
    fi
    
    if [ $? -ne 0 ]; then
        echo "Warning: Failed to download $SOURCE_FILE"
    fi
done

echo ""
echo "Cleaning up PostgreSQL COPY terminators..."

# Remove PostgreSQL COPY terminators (\.) from each file
for FILE in "$OUTPUT_DIR"/*.csv; do
    if [ -f "$FILE" ]; then
        # Remove lines containing only '\.' and empty lines, then save back
        if [[ "$OSTYPE" == "darwin"* ]]; then
            # macOS version (BSD sed)
            sed -i '' '/^\\\.$/d' "$FILE"
            sed -i '' '/^[[:space:]]*$/d' "$FILE"
        else
            # Linux version (GNU sed)
            sed -i '/^\\\.$/d' "$FILE"
            sed -i '/^[[:space:]]*$/d' "$FILE"
        fi
    fi
done

echo -e "\033[0;32mDownload complete. Files are in $OUTPUT_DIR folder.\033[0m"

# Display file listing
echo ""
echo "Downloaded files:"
echo "-----------------------------------"
for FILE in "$OUTPUT_DIR"/*.csv; do
    if [ -f "$FILE" ]; then
        FILENAME=$(basename "$FILE")
        SIZE=$(du -k "$FILE" | cut -f1)
        ROWS=$(wc -l < "$FILE")
        printf "%-20s %6s KB  %8s rows\n" "$FILENAME" "$SIZE" "$ROWS"
    fi
done
