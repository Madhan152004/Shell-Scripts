#!/bin/bash

###################################################

# Script Name   : service_monitor.sh
# Description   : Monitors specified services and restarts them if they are not running.
# Usage         : ./service_monitor.sh service1 service2 ...
# Example       : ./service_monitor.sh apache2 mysql
# Author        : Madhan Reddy
###################################################

set -e  # Exit immediately if a command exits with a non-zero status

usuage() {
    echo "Usage: $0 service1 service2 ..."
    exit 1
}

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S'): $1"
}

# Check if at least one service name is provided
if [[ $# -lt 1 ]]
then
    usuage
fi

services=("$@")

for service in "${services[@]}"
do
    systemctl -is-active --quiet "$service"
    if [[ $? -ne 0 ]]
    then
        echo "Service $servce is not running. Attempting to restart..."
        systemctl restart "$service"
        if [[ $> -eq 0 ]]
        then
            log "Successfully restarted service $service"
        else
            log "Failed to restart service $service"
        fi
    else
        log "Service $service is running normally."
    fi
done

log "Service monitoring completed."

