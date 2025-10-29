#!/bin/bash

THRESHOLD=80

echo "===== Disk Usage Report ====="
df -h | grep -vE '^Filesystem|tmpfs|devtmpfs|cdrom'
echo "=============================="

df -h | grep -vE '^Filesystem|tmpfs|devtmpfs|cdrom' | while read line; do
  usage=$(echo $line | awk '{print $5}' | sed 's/%//')
  partition=$(echo $line | awk '{print $6}')

 if [ "$usage" -ge "$THRESHOLD" ]; then
	 echo "⚠️  ALERT: $partition is ${usage}% full!"
 fi
done

