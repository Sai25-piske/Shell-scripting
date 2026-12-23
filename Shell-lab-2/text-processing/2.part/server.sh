#!/bin/bash

set -euo pipefail

# File validation

if [[ ! -f server.log ]]; then

	echo "File not found, therefore cannot proceed"
	exit 1
fi

# Set variables

error_counts=$(grep -ic "error" server.log || true)

warning_counts=$(grep -ic "warning" server.log || true)

total_lines=$(wc -l < server.log)

# Error counts

echo "Server Health Report"
echo "----------------------------"
echo ""
echo "Error counts:" $error_counts
echo ""
echo "Warning counts:" $warning_counts

# Error Details
echo ""
echo "Error Details"
grep -in "error" server.log

# Last 3 log entries
echo ""
echo "Last 3 log entries"
tail -3 server.log

# Total log counts
echo ""
echo "TOTAL LOG ENTRIES:" $total_lines

echo "Server log analysis completed"
echo "-----------------------------------"
echo ""
