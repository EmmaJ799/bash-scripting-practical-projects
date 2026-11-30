
#!/bin/bash

# Linux System Health Monitor
# Purpose: Check basic Linux system health.

echo "================================"
echo "     LINUX SYSTEM HEALTH"
echo "================================"

# 1. Check system uptime
echo ""
echo "---- SYSTEM UPTIME ----"
uptime

# 2. Check memory usage
echo ""
echo "---- MEMORY USAGE ----"
free -h

# 3. Check disk usage
echo ""
echo "---- DISK USAGE ----"
df -h /

# 4. Check CPU load
echo ""
echo "---- CPU LOAD ----"
cat /proc/loadavg

# 5. Check disk usage percentage
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo ""
echo "---- DISK ALERT ----"

if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk usage is high at ${DISK_USAGE}%"
else
    echo "Disk usage is normal at ${DISK_USAGE}%"
fi

echo ""
echo "System health check completed."
#!/bin/bash

# Linux System Health Monitor
# This script displays basic system information.

echo "================================"
echo "     LINUX SYSTEM HEALTH"
echo "================================"

echo "System Uptime:"
uptime

