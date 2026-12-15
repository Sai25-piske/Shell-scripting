#!/bin/bash

read -p "Enter movie name: " movie
read -p "Enter number of tickets: " num

if [[ $movie == "pushpa" || $movie == "RRR" || $movie == "Bahubali" ]]; then
	if [[ $num -ge 1 && $num -le 5 ]]; then
		echo " $movie booking confirmed for $num tickets "
	elif [[ $num -gt 5 ]]; then
		echo " Maximum 5 tickets allowed "
	else
		echo " Invalid ticket count "
	fi

else
	echo " Movie not available "
fi
