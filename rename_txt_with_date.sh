#!/bin/bash

##################################################

# Script Name   : rename_txt_with_date.sh
# Description   : Renames all .txt files in a specified directory by appending the current date to their filenames.
# Usage         : ./rename_txt_with_date.sh /path/to/directory
# Example       : ./rename_txt_with_date.sh /home/user/documents
# Author        : Madhan Reddy
##################################################

set -e  # Exit immediately if a command exits with a non-zero status

usuage() {
    echo "Usuage: $0 /path/to/directory"
    exit 1
}

log() {
    echo $(date '+%Y-%m-%d %H:%M:%S'): $1

}

# Check if the correct number of arguments is provided

if [[$# -ne 1 ]]
then 
    usuage
fi

dir=$1

# Validate if the provided directory exists

if [[ ! -d $dir]]
then
    echo " Error: Directory $dir doesn't exists "
    exit 1
fi

log "Starting to rename .txt files in directory $dir"

find $dir -type f -name "*.txt" | while read file
do
    dirname=$(dirname "$file")
    basename= $(basename "$file" .txt)
    new_filename="${dirname}/${basename}_$(date '+%Y-%m-%d').txt"

    mv "$file" "$new_filename"
    if [[ $? -ne 0 ]]
    then
        echo " Error: Failed to rename file $file"
        exit 1
    fi
    log "Renamed $file to $new_filename"
done

log "Renaming Completed Successfully."

