#!/bin/bash

echo "================================="
echo " Linux Security Log Monitor"
echo "================================="

LOG_FILE="/var/log/auth.log"

if [ ! -f $LOG_FILE ]; then
    echo "Log file not found."
    exit 1
fi

echo ""
echo "Checking for failed login attempts..."
grep "Failed password" $LOG_FILE | tail -10

echo ""
echo "Checking for successful logins..."
grep "Accepted password" $LOG_FILE | tail -10

echo ""
echo "Checking for sudo command usage..."
grep "sudo" $LOG_FILE | tail -10

echo ""
echo "Log monitoring completed."
