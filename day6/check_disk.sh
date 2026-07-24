#!/bin/bash
THRESHOLD=80
CURRENT=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Disk usage: $CURRENT%"

if [ $CURRENT -gt $THRESHOLD ]; then
    echo "⚠️  WARNING: Disk above ${THRESHOLD}%!"
else
    echo "✅ Disk usage is healthy."
fi
