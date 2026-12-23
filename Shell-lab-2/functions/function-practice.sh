#!/bin/bash

validate_app() {

	local application=$1
	local environment=$2

	if [[ -f app/$application.py && -f environments/$environment.txt ]]; then
		echo "$1 Application validation successful!"
	else
		echo "$1 Application validation failed!"
	fi
}

validate_app flask testing
validate_app django production
		
