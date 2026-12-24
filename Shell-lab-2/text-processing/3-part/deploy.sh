
#!/bin/bash

set -euo pipefail

# File validation
if [[ ! -f deployment.log ]]; then
    echo "File not found, cannot proceed"
    exit 1
fi

# Set variables
count_success=$(grep -ic "success" deployment.log || true)
count_failure=$(grep -ic "failed" deployment.log || true)

# Deployment status
if [[ $count_failure -gt 0 ]]; then
    deployment_status="FAILED"
else
    deployment_status="SUCCESS"
fi

# Generate report
{
    echo "Deployment Failure Analyzer"
    echo "---------------------------"
    echo ""
    echo "Success count: $count_success"
    echo "Failure count: $count_failure"
    echo ""
    echo "Failed entries:"
    grep -in "failed" deployment.log || echo "No failures found"
    echo ""
    echo "Last 4 log entries:"
    tail -n 4 deployment.log
    echo ""
    echo "Deployment Status: $deployment_status"
} > deployment-report.txt

echo "Report saved as deployment-report.txt"

