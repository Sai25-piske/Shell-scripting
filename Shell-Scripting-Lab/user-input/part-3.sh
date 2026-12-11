#!/bin/bash


# lets do something with file creation

set -e


read -p " create a text folder one: " folder1
mkdir $folder1 && cd $folder1

read -p " create a movie text: " file1
touch $file1.txt
echo " $folder1 & $file1 file is created "
cd ..

echo " ---------- Bhansali Production ------------ "


read -p " create a text folder one: " folder2
mkdir $folder2 && cd $folder2

read -p " create a movie text: " file2
touch $file2.txt
echo " $folder2 & $file2 file is created "
cd ..

echo " ---------- ARKO Production ------------ "


read -p " create a text folder one: " folder3
mkdir $folder3 && cd $folder3

read -p " create a movie text: " file3
touch $file3.txt
echo " $folder3 & $file3 file is created "

echo " ---------- Bhadrakali Production ------------ "
