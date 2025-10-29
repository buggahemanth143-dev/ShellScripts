#!/bin/bash

# CPU usage from top command (user + system)
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')

# Convert CPU usage to integer
CPU_INT=${CPU_USAGE%.*}

# Print CPU usage
echo "Current CPU Usage: $CPU_INT%"

# Check threshold (80%)
if [ "$CPU_INT" -gt 80 ]; then
	 echo "⚠ WARNING: CPU usage is above 80%!"
	        
	 # Send email alert
	 echo "High CPU Usage Alert on $(hostname): $CPU_INT%" \
	 | mail -s "CPU Usage High Alert" your@email.com
 else
	 echo "✅ CPU usage is normal."
fi

