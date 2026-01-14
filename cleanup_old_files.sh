#!/bin/bash

 ###################################
# Script Name   : cleanup_old_files.sh
# Description   : Deletes files older than a specified number of days from a given directory.
# Usage         : ./cleanup_old_files.sh /path/to/directory days
# Example       : ./cleanup_old_files.sh /var/log 30
#Author        : Madhan Reddy
###################################

set -e   # Exit immediately if a command exits with a non-zero status

usuage() {
    echo "Usuage: $0 /path/to/directory days"
    exit 1

}

# check if the correct number of arguments is provided
if [[ $# -ne 2]]
then
    usuage
fi

log(){
    echo "$(date '+%Y=%m-%d %H:%M:%S') : $1"
}

dir=$1
days=$2

# Validate if the provided directory exists
if [[ ! -d "$dir"]]
then
    echo " Error: Directory $dir doesnot Exist."
    exit 1
fi

# Check if days is a valid number
if ! [[ "$days" =~ ^[0-9]+$ ]]
then
    echo " Error: Days must be a valid number."
    exit 1
fi

log "Starting cleanup of files older than $days days in directory $dir"

# Find and delete files older than the specified number of days
find $dir -type f -mtime +$days -exec rm -f {} \;

if [[ $? --ne 0 ]]
then 
   echo " Error: Failed to delete some files."
   exit 1
fi 


log "Cleanup Completed."
