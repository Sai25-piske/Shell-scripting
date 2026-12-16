#!/bin/bash

#------------- arguments

if [[ $# -eq 0 ]]; then
	echo " Please mention Movies, Release_type and Environment "
	exit 1

elif [[ $# -eq 1 ]]; then
	echo " Please mention Release_type and Environment "
	exit 1

elif [[ $# -eq 2 ]]; then
	echo " Please mention Environment "
	exit 1

elif [[ $# -ge 4 ]]; then
	echo " Too many arguments, you can enter only two "
	exit 1
fi

#------------------ movies and file validation

if [[ $1 == "BAHUBALI" && -f movies/bahubali.txt ]] || [[ $1 == "PUSHPA" && -f movies/pushpa.txt ]] || [[ $1 == "SALAAR" && -f movies/salaar.txt ]] || [[ $1 == "KALKI" && -f movies/kalki.txt ]]; then
	echo " Movie: $1 "
	echo " Movie verification successful "

elif [[ $1 == "BAHUBALI" ]] || [[ $1 == "PUSHPA" ]] || [[ $1 == "SALAAR" ]] || [[ $1 == "KALKI" ]]; then
	echo " Movie file missing "
	exit 1
else 
	echo " Movie not registered "
	exit 1
fi

#----------------- Release validation

if [[ $2 == "theatrical" && -f releases/theatrical.txt ]] || [[ $2 == "ott-premiere" && -f releases/ott-premiere.txt ]] || [[ $2 == "direct-ott" && -f releases/direct-ott.txt ]]; then
	echo " Release Type: $2 "
	echo " Release verification successful "

elif [[ $2 == "theatrical" ]] || [[ $2 == "ott-premiere" ]] || [[ $2 == "direct-ott" ]]; then
	echo " Release file missing "
        exit 1	
else
	echo " Invalid release type "
	exit 1
fi

#-------------------- Environment validation

if [[ $3 == "Testing" ]] || [[ $3 == "Staging" ]] || [[ $3 == "Production" ]]; then
	echo " Environment: $3 "
else
	echo " Invalid environment "
	exit 1
fi

#---------------------- Ask confirmation

read -p " Do you want to approve this OTT release? (yes/no): " response

if [[ $response == "yes" ]]; then
	echo " OTT RELEASE APPROVED SUCCESSFULLY! "
	exit 0

elif [[ $response == "no" ]]; then
	echo " Display release cancelled and stop "
	exit 1
else
	echo " Display invalid confirmation and stop "
	exit 1
fi
