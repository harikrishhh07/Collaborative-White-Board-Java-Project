#!/bin/bash

# Collaborative Whiteboard Compilation Script
echo "=== Collaborative Whiteboard Compilation Script ==="

# Create build directory
mkdir -p build/classes

# Compile all Java files
echo "Compiling Java files..."
javac -d build/classes *.java

if [ $? -eq 0 ]; then
    echo "✅ Compilation successful!"
    echo "Classes compiled to: build/classes/"
else
    echo "❌ Compilation failed!"
    exit 1
fi

echo ""
echo "=== Available Commands ==="
echo "1. Start Registry Service:"
echo "   java -cp build/classes RegistryServiceImpl WhiteboardService"
echo ""
echo "2. Start User Client:"
echo "   java -cp build/classes User <username> <color> <host> <service_name>"
echo "   Example: java -cp build/classes User User1 #FF0000 localhost WhiteboardService"
echo ""
echo "3. Or use the run scripts:"
echo "   ./start-registry.sh"
echo "   ./start-user.sh"
