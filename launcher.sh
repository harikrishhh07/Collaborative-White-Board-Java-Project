#!/bin/bash

# Collaborative Whiteboard Launcher Script
echo "=========================================="
echo "    Collaborative Whiteboard Launcher    "
echo "=========================================="
echo ""

# Check if Java is installed
if ! command -v java &> /dev/null; then
    echo "❌ Java is not installed or not in PATH"
    echo "Please install Java JDK 8 or higher"
    exit 1
fi

echo "✅ Java found: $(java -version 2>&1 | head -1)"
echo ""

# Function to show menu
show_menu() {
    echo "Select an option:"
    echo "1. Compile the project"
    echo "2. Start Registry Service"
    echo "3. Start User Client (with default settings)"
    echo "4. Start User Client (custom settings)"
    echo "5. Start multiple users (demo mode)"
    echo "6. Clean build files"
    echo "7. Show help"
    echo "8. Exit"
    echo ""
    read -p "Enter your choice (1-8): " choice
}

# Function to start registry service
start_registry() {
    echo "Starting Registry Service..."
    echo "Press Ctrl+C to stop the service"
    echo ""
    ./start-registry.sh
}

# Function to start user with custom settings
start_user_custom() {
    echo "Enter user details:"
    read -p "Username: " username
    read -p "Color (hex, e.g., #FF0000): " color
    read -p "Host (default: localhost): " host
    read -p "Service name (default: WhiteboardService): " service
    
    # Set defaults
    host=${host:-localhost}
    service=${service:-WhiteboardService}
    
    echo "Starting user: $username with color $color"
    java -cp build/classes User "$username" "$color" "$host" "$service"
}

# Function to start demo with multiple users
start_demo() {
    echo "Starting demo with multiple users..."
    echo "This will open 3 user windows with different colors"
    echo ""
    
    # Start users in background
    echo "Starting User1 (Red)..."
    java -cp build/classes User "User1" "#FF0000" "localhost" "WhiteboardService" &
    sleep 2
    
    echo "Starting User2 (Blue)..."
    java -cp build/classes User "User2" "#0000FF" "localhost" "WhiteboardService" &
    sleep 2
    
    echo "Starting User3 (Green)..."
    java -cp build/classes User "User3" "#00FF00" "localhost" "WhiteboardService" &
    
    echo ""
    echo "Demo started! You should see 3 user windows."
    echo "Press Enter to stop all users..."
    read
    pkill -f "User "
    echo "Demo stopped."
}

# Main menu loop
while true; do
    show_menu
    
    case $choice in
        1)
            echo "Compiling project..."
            ./compile.sh
            echo ""
            read -p "Press Enter to continue..."
            ;;
        2)
            start_registry
            ;;
        3)
            echo "Starting User Client with default settings..."
            ./start-user.sh
            ;;
        4)
            start_user_custom
            ;;
        5)
            start_demo
            ;;
        6)
            echo "Cleaning build files..."
            rm -rf build/
            echo "Build files cleaned."
            echo ""
            read -p "Press Enter to continue..."
            ;;
        7)
            echo ""
            echo "=== Help ==="
            echo "1. First, compile the project (option 1)"
            echo "2. Start the Registry Service (option 2) - keep this running"
            echo "3. Start User Clients (option 3 or 4) in separate terminals"
            echo "4. Use the demo mode (option 5) to test with multiple users"
            echo ""
            echo "For network usage:"
            echo "- Start registry on one machine"
            echo "- Note the IP address"
            echo "- Other users connect using that IP instead of 'localhost'"
            echo ""
            read -p "Press Enter to continue..."
            ;;
        8)
            echo "Goodbye!"
            exit 0
            ;;
        *)
            echo "Invalid option. Please try again."
            ;;
    esac
    
    echo ""
done
