#!/bin/bash

set euo pipefail

# File validation

if [[ ! -f deployment.log ]]; then
	echo "File not found, therefore can't proceed"
	exit 1
fi

echo "Deployment Failure Analyzer"
echo "---------------------------"

# Set variables

count_success=$(grep -ic "success" deployment.log)

count_failure=$(grep -ic "failed" deployment.log)

failure_count=$(wc -l < deployment.log)

# Count success and failure numbers
echo ""
echo "Success count: $count_success"
echo ""
echo "Failed count: $count_failure"
echo ""

# Failed entried with line numbers

echo "Failed entries"
echo ""
grep -in "failed" deployment.log
echo ""

# last 4 log 
echo "Last 4 log entries"
echo ""
tail -4 deployment.log
echo ""

# Deployment status
echo "Deployment Status"
echo ""
if [[ $failure_count -gt 0 ]]; then
	echo "Deployment Status: FAILED"
else
	echo "Deployment Status: SUCCESS"
fi

# Save the report
echo ""
echo "Report saved as deployment-report.txt"
echo ""
./deploy.log >> /home/ubuntu/Shell-Scripting/Shell-lab-2/3-part/deployment-report.txt

echo ""
echo "Deployment Failure Analyzer successfully completed"
echo ""
echo "============================================================"

