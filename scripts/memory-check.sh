#!/bin/bash

# Get memory usage using free command
MEMORY=$(free | grep Mem)
TOTAL=$(echo $MEMORY | awk '{print $2}')
USED=$(echo $MEMORY | awk '{print $3}')
PERCENT=$(echo "$USED * 100 / $TOTAL" | bc)

# Print memory usage
echo "Memory Usage: $PERCENT%"

# Check threshold
THRESHOLD=80

if [ "$PERCENT" -gt "$THRESHOLD" ]; then
	  echo "WARNING: High Memory Usage!"
    else
	  echo "Memory usage is normal."
fi

