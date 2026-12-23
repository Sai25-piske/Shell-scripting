#!/bin/bash

set -e

set -o pipefail

# step 1-- File validation

if [[ ! -f app.log ]]; then

	echo "File missing"
	exit 1
fi

# step 2-- Variables with command

error_count=$(grep -ic "error" app.log || true)

warning_count=$(grep -ic "warning" app.log || true)

total_lines=$(wc -l < app.log)

# step 3-- Error entries

echo "Application Log Report"
echo "----------------------------"
echo "Total Errors:" $error_count
echo ""
echo "Total Warnings:" $warning_count

# step 4-- Error details

echo ""
echo "Error Details"
echo ""
grep -in "error" app.log

# step 5

echo ""
echo "Latest 5 log entries"
echo ""
tail -5 app.log

# step 6

echo ""
echo "Total Log Lines:" $total_lines

# step 7

echo ""
echo "Log analysis completed"


