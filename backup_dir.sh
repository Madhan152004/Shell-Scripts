##!/bin/bash

##############################################

# Script Name   : backup_dir.sh
# Description   : Performs backup of a specified directory and compresses it.
# Usuage:       : ./backup_dir.sh /path/to/directory /path/to/backup/location
# Example       : ./backup_dir.sh /var/log /backups/log_backup.tar.gz
# Author        : Madhan Reddy
##############################################

set -e  # Exit immediately if script fails

usuage() {

    echo "Usuage: $0 /path/to/directory /path/to/backup/location"
    exit 1
}

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S'): $1"
}


# Check if the correct number of arguments is provided

if [[ $# -ne 2]]
then
    usuage
fi

source_dir=$1
backup_location=$2

# validate oif source directory exists

if[[ ! -d "$source_dir"]]
then
    echo " Error: Source Directory $source_dir doesnot Exist."
    exit 1
fi

log "Starting backup of directory $source_dir to $backup_location"

# Perform the backup and compress it with adding date at the end of filename

tar -czf "${backup_location}_$(date '+%Y-%m-%d').tar.gz" -C "${dirname "${source_dir"}}" "$(basename "${source_dir}")"

if [[ $? -ne 0 ]]
then
    echo " Error: Backup failed."
    exit 1
fi

log "Backup Completed Successfully."