#!/bin/bash
# read user input with read -p

set -e

read -p " What is the recent movie you watched:" movie
read -p " Who was the director: " director

echo " $movie is a wonderful movie and $director is genius "
