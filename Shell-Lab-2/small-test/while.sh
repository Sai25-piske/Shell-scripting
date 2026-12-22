#!/bin/bash

count=25

while [[ $count -le 500 ]]
do 
	echo " Parts $count "
        count=$(( count +25 ))	
done
