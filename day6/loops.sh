#!/bin/bash 
# Day 6 -loops

echo "=== For loop ==="

for i in 1 2 3 4 5; do
	echo "Count: $i"
done

echo ""
echo "=== Loop through files ==="
for file in ~/cloudlab/day6/*.sh; do
	echo "Found script: $file"
done

echo""
echo "=== While Loop ==="
COUNT=1
while [ $COUNT -le 5 ]; do
echo "while count: $COUNT"
COUNT=$((COUNT + 1))
done
echo ""
echo "=== Loop with real use case ==="
SERVICES="nginx ssh cron"
for service in $SERVICES; do
    if systemctl is-active --quiet $service; then
        echo "✅ $service is running"
    else
        echo "❌ $service is stopped"
    fi
done
