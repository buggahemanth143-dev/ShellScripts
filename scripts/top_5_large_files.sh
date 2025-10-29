#!/bin/bash

# Directory provided as argument, else current directory will be used
DIR=${1:-.}

echo "Top 5 largest files in: $DIR"
echo "------------------------------------"

find "$DIR" -type f -exec du -h {} + 2>/dev/null | sort -rh | head -5

