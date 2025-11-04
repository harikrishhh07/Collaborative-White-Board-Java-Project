#!/bin/bash

# Start User Client Script
echo "=== Starting Collaborative Whiteboard User Client ==="

# Check if classes are compiled
if [ ! -d "build/classes" ]; then
    echo "Classes not found. Compiling first..."
    ./compile.sh
fi

# Default values
USERNAME="User1"
COLOR="#FF0000"
HOST="localhost"
SERVICE="WhiteboardService"

# Parse command line arguments
if [ $# -ge 1 ]; then
    USERNAME=$1
fi
if [ $# -ge 2 ]; then
    COLOR=$2
fi
if [ $# -ge 3 ]; then
    HOST=$3
fi
if [ $# -ge 4 ]; then
    SERVICE=$4
fi

echo "Starting User Client with:"
echo "  Username: $USERNAME"
echo "  Color: $COLOR"
echo "  Host: $HOST"
echo "  Service: $SERVICE"
echo ""

# Start the user client
java -cp build/classes User "$USERNAME" "$COLOR" "$HOST" "$SERVICE"
