#!/bin/bash

## Assignment one -- easy

if [[ $# -eq 0 ]]; then
	echo " use a file as , $0 file-name "
	exit 1
fi

if [[ $1 == "RCB" ]]; then
	echo " Ee Sala Cup Namde! "
elif [[ $1 == "CSK" ]]; then
	echo " Whistle Podu "
elif [[ $1 == "MI" ]]; then
	echo " Mumbai Indians "
else
	echo " Unknown team "
fi
