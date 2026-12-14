#!/bin/bash
# if-else with string comparison

read -p " who is the highest wicket taker in Test Cricket " bowler

if [[ $bowler == "Murlidharan" ]]; then
    echo "Right answer, he is the highest wicket taker in test"
else
    echo "oops wrong answer"
fi
