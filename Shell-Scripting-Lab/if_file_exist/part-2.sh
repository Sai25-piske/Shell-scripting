#!/bin/bash

set -e 

if [[ $# -eq 0 ]]; then
	echo " Write the file like this: $0 file-name "
        exit 1
fi


if [[ -f "$1" && $1 == "testing.py" ]]; then
	echo " Yes proper file "
else
	echo " file doesn't exist "
fi
