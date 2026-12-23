#!/bin/bash

echo "=================================="
echo "       PERMISSION AUDIT"
echo "=================================="

TARGET="docs/permissions-lab"

echo ""
echo "Auditing directory: $TARGET"
echo ""

for item in "$TARGET"/*; do
    if [ -e "$item" ]; then
        echo "----------------------------------"
        echo "Name: $(basename "$item")"
        echo "Permissions: $(stat -c '%A' "$item")"
        echo "Numeric Mode: $(stat -c '%a' "$item")"
        echo "Owner: $(stat -c '%U' "$item")"
        echo "Group: $(stat -c '%G' "$item")"
        echo "Type: $(stat -c '%F' "$item")"
    fi
done

echo ""
echo "Permission audit completed."
