#!/bin/bash
# if-elif-else with string and numeric checks

read -p "What is the name of Shahrukh's latest movie: " movie

if [[ $movie == "KING" ]]; then
	echo "Right and Tight answer"
else
	echo " Wrong Answer, Try again!"
fi


