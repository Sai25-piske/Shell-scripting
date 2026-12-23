#!/bin/bash

attempt=1

#-----------------script

while [[ $attempt -le 5 ]]
do
	echo "Checking deployment: Attempt: $attempt"

	if [[ $attempt -eq 3 ]]; then

		echo "Deployment successful!"
		echo "Application is ready."
		break
	else
		echo "Deployment failed!"
		attempt=$((attempt +1))
	fi
done

	while [[ $attempt -eq 5 ]]
	do 
		echo "Deployment failed after $attempt attempts!"
		attempt=$((attempt +1))

done
echo "Deployment process completed."
