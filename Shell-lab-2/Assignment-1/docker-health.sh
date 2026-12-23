#!/bin/bash

attempt=1

while [[ $attempt -le 5 ]]

do 
	echo "Checking Docker container: Attempt:$attempt"

	if [[ $attempt -eq 4 ]]; then

		echo "Container is healthy!"
		break
	else
		echo "Container is not healthy. Retrying..."
		attempt=$((attempt +1))
	fi
done

echo "Health check completed!"
