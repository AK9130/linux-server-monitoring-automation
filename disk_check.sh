#!/bin/bash
THRESHOLD=80
USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
LOG="$HOME/monitoring-project/alerts.log"
DATE=$(date '+%F %T')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
  echo "$DATE ALERT: Disk usage is ${USAGE}%" >> "$LOG"
else
  echo "$DATE OK: Disk usage is ${USAGE}%"
fi
