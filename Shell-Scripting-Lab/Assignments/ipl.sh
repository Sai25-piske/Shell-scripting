#!/bin/bash

# challenge 1 on IPL

set -e

if [[ $# -eq 0 ]]; then
	echo " Please provide team and captain "
	exit 1
elif [[ $# -eq 1 ]]; then
	echo " Please provide captain name "
	exit 1
fi

if [[ $1 == "RCB" && $2 == "Rajat" ]]; then
	echo " RCB captain verified "

      elif [[ $1 == "MI" && $2 == "Hardik" ]]; then
        echo " MI captain verified "

      elif [[ $1 == "CSK" && $2 == "Ruturaj" ]]; then
        echo " CSK captain verified "
else
        echo " Team or captain mismatch "
fi


