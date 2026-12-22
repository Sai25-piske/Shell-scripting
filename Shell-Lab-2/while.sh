#!/bin/bash

count=1

while [[ $count -le 5 ]]
do
    echo "Checking deployment: $count"
    count=$((count + 2))
done
