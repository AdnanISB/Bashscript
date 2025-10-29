#!/bin/bash


threshold=80
usage=$( df / | grep / | awk '{print $5}' | sed s'/%//g')

if [ $usage -gt $threshold ]; then
	echo "Alert : Disk usage is above $threshold% - Currently at $usage"
else
	echo "Disk usage is normal : $usage"
fi
