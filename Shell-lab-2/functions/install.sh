#!/bin/bash

service=$1

read -p "Which package are you willing to install: " service
    
echo "---------------- Installing $service ----------------- "

sudo apt install $service -y

echo "$service Installed successfully"

