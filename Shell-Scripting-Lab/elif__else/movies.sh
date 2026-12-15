#!/bin/bash

## Assignment moderate 

if [[ $# -eq 0 ]]; then
	echo " Please provide a movie name "
	exit 1
fi

if [[ $1 == "Bahubali" ]]; then
	echo " Prabhas movie found "
elif [[ $1 == "Pushpa" ]]; then
	echo " Allu Arjun movie found "
elif [[ $1 == "RRR" ]]; then
	echo "Ram Charan and NTR movie found"
else
	echo "Movie not in our database"
fi

