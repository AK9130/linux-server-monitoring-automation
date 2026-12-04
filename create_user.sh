#!/bin/bash
# Usage: sudo ./create_user.sh username

if [ "$EUID" -ne 0 ]; then
  echo "Run with sudo: sudo ./create_user.sh username"
  exit 1
fi

if [ -z "$1" ]; then
  echo "Usage: sudo ./create_user.sh username"
  exit 1
fi

USERNAME="$1"
LOG="/home/ubuntu/monitoring-project/user_audit.log"

if id "$USERNAME" &>/dev/null; then
  echo "User $USERNAME already exists"
  exit 1
fi

adduser --disabled-password --gecos "" "$USERNAME"
chmod 750 "/home/$USERNAME"
echo "$(date '+%F %T') Created user $USERNAME" >> "$LOG"
echo "User $USERNAME created"
