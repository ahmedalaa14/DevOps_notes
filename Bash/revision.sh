#!/bin/bash

first_name_last_name="Alice"
source_file="/etc/config.yaml"
count=42
x=10

echo ${first_name_last_name}

if [[ 3 -gt 4 ]]; then
    echo "This will never be printed"
fi



action="$1"


case "$action" in
  start)
    echo "Starting service";;
  stop)
    echo "Stopping service";;
  restart)
    echo "Restarting service";;
  *)
    echo "Usage: $0 {start|stop|restart}";;
esac

i=1
while [[ $i -le 3 ]]; do
    echo "Iteration $i"
    i=$(( i + 1 ))
done