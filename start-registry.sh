#!/bin/bash

# Start Registry Service Script
echo "=== Starting Collaborative Whiteboard Registry Service ==="

# Check if classes are compiled
if [ ! -d "build/classes" ]; then
    echo "Classes not found. Compiling first..."
    ./compile.sh
fi

# Get local IP address
echo "Getting local IP address..."
LOCAL_IP=$(ifconfig | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | head -1)

if [ -z "$LOCAL_IP" ]; then
    LOCAL_IP="localhost"
fi

echo "Local IP: $LOCAL_IP"
echo "Starting Registry Service on port 4800..."

# Start the registry service
java -cp build/classes RegistryServiceImpl WhiteboardService

echo "Registry Service started!"
echo "Other users can connect using: $LOCAL_IP"
