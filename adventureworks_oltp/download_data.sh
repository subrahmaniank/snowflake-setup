#!/bin/bash
# download_data.sh
# Downloads AdventureWorks OLTP CSV data files from Microsoft's GitHub repository

BASE_URL="https://raw.githubusercontent.com/microsoft/sql-server-samples/master/samples/databases/adventure-works/oltp-install-script/"

FILES=(
    "Address.csv"
    "AddressType.csv"
    "BillOfMaterials.csv"
    "BusinessEntity.csv"
    "BusinessEntityAddress.csv"
    "BusinessEntityContact.csv"
    "ContactType.csv"
    "CountryRegion.csv"
    "CountryRegionCurrency.csv"
    "CreditCard.csv"
    "Culture.csv"
    "Currency.csv"
    "CurrencyRate.csv"
    "Customer.csv"
    "Department.csv"
    "Document.csv"
    "EmailAddress.csv"
    "Employee.csv"
    "EmployeeDepartmentHistory.csv"
    "EmployeePayHistory.csv"
    "Illustration.csv"
    "JobCandidate.csv"
    "Location.csv"
    "Password.csv"
    "Person.csv"
    "PersonCreditCard.csv"
    "PersonPhone.csv"
    "PhoneNumberType.csv"
    "Product.csv"
    "ProductCategory.csv"
    "ProductCostHistory.csv"
    "ProductDescription.csv"
    "ProductDocument.csv"
    "ProductInventory.csv"
    "ProductListPriceHistory.csv"
    "ProductModel.csv"
    "ProductModelIllustration.csv"
    "ProductModelProductDescriptionCulture.csv"
    "ProductPhoto.csv"
    "ProductProductPhoto.csv"
    "ProductReview.csv"
    "ProductSubcategory.csv"
    "ProductVendor.csv"
    "PurchaseOrderDetail.csv"
    "PurchaseOrderHeader.csv"
    "SalesOrderDetail.csv"
    "SalesOrderHeader.csv"
    "SalesOrderHeaderSalesReason.csv"
    "SalesPerson.csv"
    "SalesPersonQuotaHistory.csv"
    "SalesReason.csv"
    "SalesTaxRate.csv"
    "SalesTerritory.csv"
    "SalesTerritoryHistory.csv"
    "ScrapReason.csv"
    "Shift.csv"
    "ShipMethod.csv"
    "ShoppingCartItem.csv"
    "SpecialOffer.csv"
    "SpecialOfferProduct.csv"
    "StateProvince.csv"
    "Store.csv"
    "TransactionHistory.csv"
    "TransactionHistoryArchive.csv"
    "UnitMeasure.csv"
    "Vendor.csv"
    "WorkOrder.csv"
    "WorkOrderRouting.csv"
)

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="$SCRIPT_DIR/data"

# Create data directory if it doesn't exist
if [ ! -d "$OUTPUT_DIR" ]; then
    mkdir -p "$OUTPUT_DIR"
    echo "Created data directory: $OUTPUT_DIR"
fi

echo "Downloading AdventureWorks OLTP data files..."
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
