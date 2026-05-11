#!/bin/bash

# disk_report.sh - Report the top 5 large items in a directory

TARGET_DIR="$1"

# echo  "Target directory: $TARGET_DIR"

if [[ -z "$TARGET_DIR" ]]; then
	echo  "ERROR: No directory specified."
	echo  "Usage: $0 <directory>"
	exit 1
fi

# Check if the path exists and is a directory
if [[ ! -d "$TARGET_DIR" ]]; then
	echo "ERROR: "$TARGET_DIR" does not exist or is not a directory."
	exit 1
fi

echo "Scanning: $TARGET_DIR"
echo "Top 5 largest items in $TARGET_DIR:"
echo "------------------------------------------"
du -sh "$TARGET_DIR"/* 2>/dev/null | sort -rh | head -5

