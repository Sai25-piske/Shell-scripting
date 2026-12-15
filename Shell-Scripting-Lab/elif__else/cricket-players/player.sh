#!/bin/bash

# assignment difficult


if [[ $# -eq 0 ]]; then
	echo "Please enter player name"
	exit 1
fi

if [[ $1 == virat ]]; then
	if [[ -f virat.txt ]]; then
		echo "Virat Kohli file found"
	else
		echo " Player file missing"
fi

elif [[ $1 == rohit ]]; then
        if [[ -f rohit.txt ]]; then
                echo "Rohit Sharma file found"
        else
                echo " Player file missing"
fi

elif [[ $1 == dhoni ]]; then
        if [[ -f dhoni.txt ]]; then
                echo "MS Dhoni file found"
        else
                echo " Player file missing"
fi

else
	echo " Player not Supported"
	
fi

