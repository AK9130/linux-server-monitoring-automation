#!/bin/bash
CPU_LIMIT=80
MEM_LIMIT=80
LOG="$HOME/monitoring-project/alerts.log"
DATE=$(date '+%F %T')
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d. -f1)
MEM=$(free | awk '/Mem:/ {printf "%d", $3/$2*100}')
if [ "$CPU" -gt "$CPU_LIMIT" ]; then echo "$DATE ALERT: CPU usage is ${CPU}%" >> "$LOG"; fi
if [ "$MEM" -gt "$MEM_LIMIT" ]; then echo "$DATE ALERT: Memory usage is ${MEM}%" >> "$LOG"; fi
echo "$DATE CPU=${CPU}% MEM=${MEM}%"
