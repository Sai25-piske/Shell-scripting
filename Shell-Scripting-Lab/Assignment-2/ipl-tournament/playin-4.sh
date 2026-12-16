#!/bin/bash

#---------------- arguments

if [[ $# -eq 0 ]]; then
	echo " Please provide team, match and environment "
	exit 1

elif [[ $# -eq 1 ]]; then
	echo " Please provide match and environment "
	exit 1

elif [[ $# -eq 2 ]]; then
	echo " Please provide environment "
	exit 1
fi



#---------------- team and file

if [[ $1 == "RCB" && -f teams/rcb.txt || $1 == "CSK" && -f teams/csk.txt || $1 == "MI" && -f teams/mi.txt || $1 == "KKR" && -f teams/kkr.txt ]]; then
	echo " Team registration verified "
elif [[ $1 == "RCB" || $1 == "CSK" || $1 == "KKR" || $1 == "MI" ]]; then
	echo " Team registration file missing "
	exit 1
else
	echo " Team not registered "
	exit 1
fi

#------------------ match and file

if [[ $2 == "Qualifier" && -f matches/qualifier.txt || $2 == "Eliminator" && -f matches/eliminator.txt || $2 == "Final" && -f matches/final.txt ]]; then
        echo " Match schedule verified "

elif [[ $2 == "Qualifier" || $2 == "Eliminator" || $2 == "Final" ]]; then
        echo " Match schedule not found "
        exit 1
else
        echo " Invalid match type "
        exit 1
fi

#-------------------- environment

if [[ $3 == "testing" ]]; then
	echo " Environment: Testing "
elif [[ $3 == "production" ]]; then
	echo " Environment: Production "
else
	echo " Invalid Environment "
fi

#----------------- final check

echo " Team: $1"
echo " Match: $2"
echo " Environment: $3"
echo " IPL match approved successfully"
