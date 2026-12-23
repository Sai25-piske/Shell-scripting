#!/bin/bash

attempt=1

# Step 1: Continue until maximum 5 attempts
while [[ $attempt -le 5 ]]

do 
	echo "Checking service.... Attempt:$attempt"

	if [[ $attempt -eq 3 ]]; then
		echo "Service is running!"
		break
	else
		echo "Service not available. Retrying..."
		attempt=$((attempt +1))
	fi
done

echo "Service check completed."
