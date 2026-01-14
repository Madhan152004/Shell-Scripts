#!/bin/bash

##############################################
# Script Name   : Connectivity_script.sh
# Description   : Checks network connectivity to a specified host and logs the result.
# Usage         : ./Connectivity_script.sh hostname_or_ip
# Example       : ./Connectivity_script.sh google.com
# Author        : Madhan Reddy
##############################################

set -e # Exit immediately if a command exits with a non-zero status

usuage() {
    echo "Usuage: $0 hostname_or_ip"
    exit 1
}

# Check if required argument is provided

if [[ $# -ne 1 ]]
then
    usuage
fi

host=$1

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S'): $1"
}

log "Starting connectivity check to host: $host"

ping -c 4 $host > /dev/null

if [[ $? -eq 0 ]]
then
    log "Success: Host $host is reachable."
else
    log "Error: Host $host is not reachable."
    exit 1
fi

log "Connectivity check completed."