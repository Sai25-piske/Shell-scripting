#!/bin/bash

user_pin=""

while [[ $user_pin != "2595" ]]
do
	read -p "Enter PIN: " user_pin

	if [[ $user_pin != "2595" ]]; then
		echo "Incorrect PIN. Please try again."
	fi
done

echo "Successfully logged in "

