#!/bin/bash

set -euo pipefail

# File validation

if [[ ! -f deployment.log ]]; then
	echo "File not found"
	exit 1
fi
    
# Pipe starts
echo ""
echo "DETAILS"
echo ""
echo "============================"
echo ""

# Count of entries
echo "A.Count of Entries"
echo ""
echo "Failed Count"
cat deployment.log | grep -i "failed" | wc -l || true
echo ""
echo "Warning Count"
cat deployment.log | grep -i "warning" | wc -l || true
echo ""

# Success entries
echo "Success Entries"
echo ""
cat deployment.log | grep -in "success" || true
echo ""

# last two
echo "Last 2 failed entries"
echo ""
cat deployment.log | grep -in "failed" | tail -n 2 || true
	
	{	
		echo ""
		echo "Failed entries"
		echo ""
		cat deployment.log | grep -in "failed"
		echo ""
	} > failed-entries.txt || echo "No failed entries found"
echo ""
echo "Finished Report Analysis"
echo "Report generated on: $(date)" >> failed-entries.txt
echo ""


