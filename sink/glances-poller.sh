#!/usr/bin/env bash
# Polls the Glances box's REST API every <period-seconds> (default 3) so the agent does real work.
# 3 s is the harness's choice: the command reference and man page of Glances 4.5.9 give 3 s as
# the default refresh time, and the program itself defaults to 2 s.
# Usage: glances-poller.sh <glances-ip> [period-seconds]
set -u
ip=$1 period=${2:-3}
while true; do
  code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "http://$ip:61208/api/4/all")
  echo "$(date -u +%FT%TZ) $code"
  sleep "$period"
done
