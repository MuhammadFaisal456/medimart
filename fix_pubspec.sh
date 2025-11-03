#!/bin/bash

FILE="pubspec.yaml"

# Backup the original file
cp $FILE "${FILE}.bak"
echo "Backup created at ${FILE}.bak"

# Fix indentation of dependencies
awk '
  BEGIN {in_dep=0}
  /^dependencies:/ {print; in_dep=1; next}
  in_dep && /^[[:space:]]*flutter:/ {print "  flutter:"; next}
  in_dep && /^[[:space:]]*sdk: flutter/ {print "    sdk: flutter"; next}
  in_dep && /^[[:space:]]*#/ {print $0; next}  # keep comments
  in_dep && /^[[:space:]]*[^[:space:]]/ {print "  "$0; next}  # indent other deps
  {print}
' $FILE > "${FILE}.tmp"

# Replace original file
mv "${FILE}.tmp" $FILE
echo "Dependencies fixed in $FILE"

