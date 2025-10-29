#!/bin/bash
#dissk Usage for root filesystem "/"
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
#NR==2 → Only the 2nd row (first actual data line)

#{print $5} → Print the 5th column (Use%)

# Print disk usage
echo "Disk Usage: $DISK_USAGE%"

# Check threshold
THRESHOLD=80

if [ "$DISK_USAGE" -gt "$THRESHOLD" ]; then
	    echo "WARNING: High Disk Usage on /"
    else
	    echo "Disk usage is normal."
fi

