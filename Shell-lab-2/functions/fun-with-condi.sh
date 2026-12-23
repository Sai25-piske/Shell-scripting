#!/bin/bash

check_service() {
    local service=$1

    if systemctl is-active --quiet "$service"; then
        echo "$service is running"
    else
        echo "$service is not running"
    fi
}

check_service nginx
check_service docker
