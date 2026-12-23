#!/bin/bash

check_disk() {
    local server=$1
    local usage=85
    local storage=12g

    echo "$server disk usage is $usage%"
    echo "Also storage is $storage"
}

check_disk web1
