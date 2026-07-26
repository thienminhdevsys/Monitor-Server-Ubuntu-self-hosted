#!/bin/bash

echo "Checking if stress-ng is installed..."
if ! command -v stress-ng &> /dev/null; then
    echo "stress-ng not found, installing..."
    sudo apt install stress-ng -y
fi

echo "Starting load test..."
# --- bạn tự điền lệnh stress-ng ở đây ---
stress-ng --cpu 2 --timeout 60s

echo "Load test finished. Check your Netdata dashboard for the spike."
