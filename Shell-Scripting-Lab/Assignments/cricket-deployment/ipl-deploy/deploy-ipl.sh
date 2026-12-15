#!/bin/bash

## no arguments

if [[ $# -eq 0 ]]; then
	echo " Please provide team and environment "
	exit 1
elif [[ $# -eq 1 ]]; then
	echo " Please provide deployment environment "
	exit 1
fi

# team and file variables

if [[ $1 == "RCB" && -f rcb.txt ]]; then
	team="Royal Challengers Bangalore"

elif [[ $1 == "CSK" && -f csk.txt ]]; then
	team="Chennai Super Kings"

elif [[ $1 == "MI" && -f mi.txt ]]; then
        team="Mumbai Indians"
       
elif [[ $1 == "KKR" && -f kkr.txt ]]; then
        team="Kolkata Knight Riders"

elif [[ $1 == "RCB" || $1 == "CSK" || $1 == "MI" || $1 == "KKR" ]]; then
	echo " Team report file missing "
	exit 1
else 
	echo " Team not supported "
fi

# environment variables

if [[ $2 == "testing" ]]; then
	echo " $team report-ready and Testing deployment successful "
elif [[ $2 == "production" ]]; then
	echo " $team report-ready and Production deployment successful "
else
	echo " Invalid deployment environment "
fi

