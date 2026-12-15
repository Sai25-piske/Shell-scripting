#!/bin/bash
# variables, expansion, and command substitution $(...)

# player and file variable

if [[ $# -eq 0 ]]; then
	echo " Please provide player and environment "
	exit 1
elif [[ $# -eq 1 ]]; then
	echo " Please provide environment "
	exit 1
fi

if [[ $1 == "virat" && -f virat.txt ]]; then
	player="Virat Kohli"
elif [[ $1 == "rohit" && -f rohit.txt ]]; then
	player="Rohit Sharma"
elif [[ $1 == "dhoni" && -f dhoni.txt ]]; then
	player="Ms Dhoni"

elif [[ $1 == "virat" || $1 == "rohit" || $1 == "dhoni" ]]; then
	echo " Player file is missing "
	exit 1
else
	echo " Player not supported "
	exit 1
fi

# environment

if [[ $2 == "prod" ]]; then
	echo " $player development production successful"
elif [[ $2 == "dev" ]]; then
	echo " $player development development successful"
else 
	echo " Invalid environment "
fi


