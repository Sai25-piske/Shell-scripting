#!/bin/bash
# if-else with string comparison

read -p " For which song did arijit singh won a National Award:--" song

if [[ $song == "binte dil" ]]; then
	echo " yes it is the right answer" 
else
	echo " Ooops wrong answer try again!!!! "
fi
