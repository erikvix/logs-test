#!/bin/bash
LOGFILE=/var/log/fake-logs.log

mkdir -p /var/log
touch $LOGFILE

while true; do
  echo "{\"time\":\"$(date)\", \"level\":\"INFO\", \"user\":$(shuf -i 1000-9999 -n 1), \"msg\":\"logou no sistema\"}" >> $LOGFILE
  sleep 2
done
