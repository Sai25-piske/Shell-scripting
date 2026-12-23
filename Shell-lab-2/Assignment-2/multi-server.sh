#!/bin/bash

for server in web1 app1 db1
do
	attempt=1

	while [[ $attempt -le 3 ]]
	do
		echo "Checking server: $server"

		if [[ $server == "web1" && $attempt -eq 2 ]] || [[ $server == "app1" && $attempt -eq 3 ]]; then
			echo "Attempt $attempt: $server Server is healthy!"
			break

		elif [[ $server == "db1" ]]; then

			echo "Attempt $attempt: $server Server unhealthy"
			attempt=$((attempt +1))

		else
			echo "Attempt $attempt: $server Server unhealthy"
			attempt=$((attempt +1))
		fi
	done

	if [[ $attempt -gt 3 ]]; then
		echo "Server failed after 3 attempts!"
	fi

done

echo ""
echo "All server checks completed!"
