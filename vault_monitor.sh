#!/bin/bash

#define the vault path
VAULT_DIR="$HOME/secure_vault"
REPORT="$VAULT_DIR/vault_report.txt"

#start the report with a clear header
echo "--- VAULT SECURITY REPORT ---" > "$REPORT"
echo "Generated on: $(date)" >> "$REPORT"
echo "----------------------------------" >> "$REPORT"

# Loop through every file in the vault
for file in "$VAULT_DIR"/*; do

    # Skip the report file itself so we don't monitor the report
    if [ "$file" == "$REPORT" ]; then
        continue
    fi

    # Extract the info using 'stat'
    # %n = name, %s = size, %y = last modified, %a = numeric permissions
    FILENAME=$(stat -c "%n" "$file")
    SIZE=$(stat -c "%s" "$file")
    MOD_DATE=$(stat -c "%y" "$file")
    PERM=$(stat -c "%a" "$file")

    # Write the info to the report file
    echo "File: $FILENAME" >> "$REPORT"
    echo "Size: $SIZE bytes" >> "$REPORT"
    echo "Modified: $MOD_DATE" >> "$REPORT"
    echo "Permissions: $PERM" >> "$REPORT"

    # 3. The Security Risk Check
    # "More open than 644" means the number is mathematically higher
    if [ "$PERM" -gt 644 ]; then
        echo "⚠️ SECURITY RISK DETECTED" >> "$REPORT"
    fi

    echo "----------------------------" >> "$REPORT"
done

# 4. Confirmation
echo "Monitoring complete. Report created at: $REPORT"
