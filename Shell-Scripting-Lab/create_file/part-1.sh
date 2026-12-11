#!/bin/bash
# create a file; && runs on success, || runs on failure

read -p " which file you want to create: " filename

touch "$filename" && echo "file bann gayi: $filename" || echo "file nahi bani"
