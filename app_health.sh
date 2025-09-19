#!/bin/bash

# -----------------------------
# Application Health Checker
# -----------------------------

# URL to check
APP_URL="https://example.com"

# Get HTTP status code
STATUS_CODE=$(curl -s -o /dev/null -w "%{http_code}" $APP_URL)

# Check status
if [ "$STATUS_CODE" -eq 200 ]; then
    echo "Application is UP! ✅"
else
    echo "Application is DOWN! ❌ (Status code: $STATUS_CODE)"
fi
