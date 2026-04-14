#!/bin/bash

LOG_FILE="system_usage.log"

echo "Starting System Monitor..." 
echo "Press CTRL+C to stop."

while true
do
    # Date & Time
    TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

    # CPU Usage (percentage)
    CPU=$(top -bn1 | grep "Cpu(s)" | \
          awk '{print 100 - $8}')

    # RAM Usage
    RAM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
    RAM_USED=$(free -m | awk '/Mem:/ {print $3}')
    RAM_PERCENT=$(awk "BEGIN {printf \"%.2f\", ($RAM_USED/$RAM_TOTAL)*100}")

    # Output
    echo "$TIMESTAMP | CPU: $CPU% | RAM: $RAM_PERCENT%" | tee -a $LOG_FILE

    # Wait 2 seconds
    sleep 2
done
