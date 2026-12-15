#!/bin/bash

set -e 

read -p " What is Salman khan's first movie: " movie
if [[ $movie == "biwi ho toh aisi" ]] then
	echo " Correct Answer" 
else 
	echo " Try one more time "
fi

read -p " His birth name: " name
if [[ $name == "Abdul Rashid Salim Salman Khan" ]] then
	echo " Lajawaab"
else 
	echo " Try again" 
fi
