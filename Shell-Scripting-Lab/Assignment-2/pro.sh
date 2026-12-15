
#!/bin/bash

# Step 1: Validate arguments

if [[ $# -eq 0 ]]; then
    echo "Please provide application and environment"
    exit 1

elif [[ $# -eq 1 ]]; then
    echo "Please provide environment"
    exit 1
fi

# Step 2: Validate application and application file

if [[ $1 == "piskegram" && -f applications/piskegram.txt ]]; then
    echo "Application: piskegram"

elif [[ $1 == "cricket" && -f applications/cricket.txt ]]; then
    echo "Application: cricket"

elif [[ $1 == "movies" && -f applications/movies.txt ]]; then
    echo "Application: movies"

elif [[ $1 == "piskegram" || $1 == "cricket" || $1 == "movies" ]]; then
    echo "Application file not found"
    exit 1

else
    echo "Application not supported"
    exit 1
fi

# Step 3: Validate environment and configuration file

if [[ $2 == "dev" && -f configs/dev.conf ]]; then
    echo "Environment: dev"

elif [[ $2 == "prod" && -f configs/prod.conf ]]; then
    echo "Environment: prod"

elif [[ $2 == "test" && -f configs/test.conf ]]; then
    echo "Environment: test"

elif [[ $2 == "dev" || $2 == "prod" || $2 == "test" ]]; then
    echo "Environment configuration missing"
    exit 1

else
    echo "Invalid environment"
    exit 1
fi

# Step 4: Deployment success

echo "Application file verified"
echo "Configuration verified"
echo "Deployment successful"

