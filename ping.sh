#!/bin/bash
URL="https://commentanalyzer.onrender.com/healthz"
STATUS=$(curl -s -o /dev/null -w "%{http_code}" $URL)

if [ "$STATUS" -ne 200 ]; then
  echo "Health check failed with status $STATUS"
  # Optional: send email, ping Slack, etc.
else
  echo "Health check OK"
fi
