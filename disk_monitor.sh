#!/bin/bash

###############################################################################
# Script Name  : disk_monitor_cron.sh
# Author       : Madhan Reddy
# Created Date : 14-Jan-2026
# Description  : Monitor disk usage. If usage exceeds threshold, log and send alert email.
#               Designed to run as a cron job without manual input.
###############################################################################

set -e  # Exit immediately if a command exits with a non-zero status
THRESHOLD=80  # Disk usage percentage threshold
ALERT_EMAIL="madhan152001@gmail.com" # Email to send alerts to
LOG_FILE="/var/log/disk_monitor.log"  # Log file path

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S'): $1" >> "$LOG_FILE"
}

# Get current disk usage percentage of root partition

df -h | awk 'NR>1 { print $5 " " $1 " "  $6 }' | while read -r usuage device mountpoint
do
    usuage_percent= ${echo $usuage | sed 's/%//'}
    if [[ $usuage_percent -ge $THRESHOLD ]]
    then
        Message="Alert: Disk Usuage on ${mountpoint} (${device}) is at ${usuage_percent}%"
        log "$Message"                                                                                                                                                                                                          
        echo "$Message" | mail -s "Disk Usuage Alert on ${device}" "$ALERT_EMAIL" 
    fi
done
    