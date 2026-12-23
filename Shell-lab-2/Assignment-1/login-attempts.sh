#!/bin/bash

user_pin=""
attempt=1

while [[ $user_pin != "2521" && $attempt -le 3 ]]
do
	read -p "Enter PIN:" user_pin

	if [[ $user_pin != "2521" ]]; then
		echo "Incorrect PIN. Try again!"
		attempt=$((attempt +1))
	fi

done

if [[ $user_pin == "2521" ]]; then
	echo "Access granted"
else
	echo "Account locked"
fi
