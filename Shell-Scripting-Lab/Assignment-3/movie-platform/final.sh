#!/bin/bash

#------------ arguments
if [[ $# -eq 0 ]]; then
    echo "Please enter movie, environment and access"
    exit 1
elif [[ $# -eq 1 ]]; then
    echo "Please enter environment and access"
    exit 1
elif [[ $# -eq 2 ]]; then
    echo "Please enter access"
    exit 1
elif [[ $# -gt 3 ]]; then
    echo "Too many arguments"
    exit 1
fi

#------------ movies validation
if [[ $1 == "AVATAR" && -f movies/avatar.txt || $1 == "INTERSTELLAR" && -f movies/interstellar.txt || $1 == "INCEPTION" && -f movies/inception.txt || $1 == "INCEPTION" && -f movies/inception.txt || $1 == "DUNE" && -f movies/dune.txt || $1 == "THE MATRIX" && -f movies/the_matrix.txt ]]; then
    echo "Movie: $1"
    echo "Movie verification successful"
elif [[ $1 == "AVATAR" || $1 == "INTERSTELLAR" || $1 == "INCEPTION" || $1 == "DUNE" || $1 == "THE MATRIX" ]]; then
    echo "Movie file missing"
    exit 1
else
    echo "Movie not registered"
    exit 1
fi

#----------- environment validation
if [[ $2 == "testing" && -f environments/testing.txt || $2 == "staging" && -f environments/staging.txt || $2 == "production" && -f environments/production.txt ]]; then
    echo " Environment: $2"
    echo "Environment verification successful"
elif [[ $2 == "testing" || $2 == "staging" || $2 == "production" ]]; then
    echo "Environment configuration missing"
    exit 1
else
    echo "Invalid environment"
    exit 1
fi

#----------- access validation
if [[ $3 == "admin" && -f access/admin.txt || $3 == "manager" && -f access/manager.txt || $3 == "viewer" && -f access/viewer.txt ]]; then
    echo "Role: $3"
    echo "Access verification successful"
elif [[ $3 == "admin" || $3 == "manager" || $3 == "viewer" ]]; then
    echo "Access configuration missing"
    exit 1
else
    echo "Invalid role"
    exit 1
fi

#----------- deployment permission
if [[ $3 == "admin" && ( $2 == "testing" || $2 == "staging" || $2 == "production" ) ]]; then
    echo "Deployment permission granted"
elif [[ $3 == "manager" && ( $2 == "testing" || $2 == "staging" ) ]]; then
    echo "Deployment permission granted"
elif [[ $3 == "viewer" && ( $2 == "testing" ) ]]; then
    echo "Deployment permission granted"
else
    echo "Deployment permission denied"
    exit 1
fi

#----------- user confirmation
read -p "Do you want to deploy this movie? (yes/no): " user_input
if [[ $user_input == "yes" ]]; then
    echo "$1 MOVIE DEPLOYED SUCCESSFULLY!"
elif [[ $user_input == "no" ]]; then
    echo "Deployment canceled"
    exit 1
else
    echo "Invalid Confirmation"
    exit 1
fi

