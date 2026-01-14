#!/bin/bash

##############################################
# Script Name   : Docker_Cleanup.sh
# Description   : Cleans up unused Docker images, containers, volumes, and networks to free up disk space.
# Usage         : ./Docker_Cleanup.sh
################################################

set -e # Exit immediately if a command exits with a non-zero status

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S'): $1"
}

log "Starting Docker cleanup process."

# Remove unused Docker Containers
log "Removing unused Docker containers..."

docker container prune -f
if [[ $? -ne 0 ]]
then
    echo "error: Failed to remove unuseed Docker containers. "
    exit 1
fi

# Remove unused Docker Images
log "Removing unused Docker images..."

docker image prune -a -f  
if [[ $? -ne 0 ]]
then
    echo "Error: Failed to remove unused Docker images."
    exit 1
fi  

# Remove unused Docker Volumes
log "Removing unused Docker volumes..."

docker volume prune -f
if [[ $? -ne 0 ]]
then
    echo "Error: Failed to remove unused Docker volumes."
    exit 1
fi

# Remove unused Docker Networks
log "Removing unused Docker networks..."
docker network prune -f
if [[ $? -ne 0 ]]
then
    echo "Error: Failed to remove unused Docker networks."
    exit 1
fi

log "Docker cleanup process completed successfully."