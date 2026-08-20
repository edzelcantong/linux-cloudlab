#!/bin/bash
#
#

NAME="Edzel"
SCHOOL="OLFU"

echo "My name is $NAME"
echo "I am studying at $SCHOOL"
echo "Today is $(date)"
echo "I am logged in as $(whoami)"

DISK=75 

if [ $DISK -gt 80 ]; then
echo "Warning: Disk is high"
else 
echo "Disk is OK"
fi


for service in nginx ssh cron; do
	if systemctl is-active --quiet $service; then
		echo "$service is running"
	else 
		echo "$service is stopped"
	fi
done 

server_report() {
	echo "=== Server Report ==="
	echo "Today is $(date)"

	for service in nginx ssh cron; do
		if systemctl is-active --quiet $service; then 
			echo "$service is running"
		else
			echo "$service stopped"

		fi

	done

}

server_report
