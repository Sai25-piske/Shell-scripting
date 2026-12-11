#!/bin/bash


# lets do something with file creation

set -e


read -p " create a text file one: " file1

touch $file1.txt
echo " $file1 file is created "

read -p " create a text file two: " file2

touch $file2.txt
echo " $file2 file is created"

read -p " create a text file three: " file3

touch $file3.txt
echo " $file3 file is created"
