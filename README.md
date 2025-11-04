# Collaborative Whiteboard Application

A real-time collaborative whiteboard application built with Java RMI (Remote Method Invocation) that allows multiple users to draw, erase, and collaborate on a shared canvas.

## Features

- **Real-time Collaboration**: Multiple users can draw simultaneously on the same canvas
- **Drawing Tools**: 
  - Freehand drawing (Write mode)
  - Eraser tool
  - Line drawing
  - Rectangle drawing
  - Oval/Circle drawing
- **Color Support**: Each user can choose their own drawing color
- **User Management**: See all connected users in real-time
- **Screenshot Capture**: Save the current canvas state
- **Clear Canvas**: Clear the entire whiteboard

## Architecture

The application uses Java RMI for distributed communication:
- **RegistryService**: Central service that manages user registration and message broadcasting
- **UserInterface**: Remote interface that defines communication methods between users
- **User**: Client application that implements the whiteboard GUI and drawing functionality

## Prerequisites

- Java Development Kit (JDK) 8 or higher
- Network connectivity for multi-user collaboration

## Quick Start

### 1. Compile the Project

```bash
./compile.sh
```

### 2. Start the Registry Service

In one terminal window:
```bash
./start-registry.sh
```

This will start the central registry service on port 4800.

### 3. Start User Clients

In separate terminal windows (one for each user):
```bash
# Start first user
./start-user.sh User1 "#FF0000" localhost WhiteboardService

# Start second user (in another terminal)
./start-user.sh User2 "#0000FF" localhost WhiteboardService

# Start third user (in another terminal)
./start-user.sh User3 "#00FF00" localhost WhiteboardService
```

## Manual Usage

### Compile
```bash
mkdir -p build/classes
javac -d build/classes *.java
```

### Start Registry Service
```bash
java -cp build/classes RegistryServiceImpl WhiteboardService
```

### Start User Client
```bash
java -cp build/classes User <username> <color> <host> <service_name>
```

**Parameters:**
- `username`: Display name for the user
- `color`: Drawing color in hex format (e.g., #FF0000 for red)
- `host`: IP address or hostname of the registry service
- `service_name`: Name of the registry service (usually "WhiteboardService")

## Usage Instructions

### Drawing Tools

1. **Write**: Click and drag to draw freehand lines
2. **Erase**: Click and drag to erase parts of the drawing
3. **Line**: Click and drag to draw straight lines
4. **Rectangle**: Click and drag to draw rectangles
5. **Oval**: Click and drag to draw ovals/circles
6. **Clear**: Clears the entire canvas for all users
7. **Save**: Captures a screenshot of the current canvas

### User Interface

- **Left Panel**: Drawing canvas where all users collaborate
- **Right Panel**: 
  - User list showing all connected users
  - Tool buttons for drawing operations

### Network Configuration

For users on different machines:
1. Start the registry service on one machine
2. Note the IP address of that machine
3. Other users should connect using that IP address instead of "localhost"

Example for remote connection:
```bash
java -cp build/classes User User1 "#FF0000" 192.168.1.100 WhiteboardService
```

## Troubleshooting

### Common Issues

1. **"Connection refused" error**: 
   - Ensure the registry service is running
   - Check if port 4800 is available
   - Verify the host IP address is correct

2. **"Class not found" error**:
   - Run `./compile.sh` to compile the project
   - Ensure you're using the correct classpath

3. **RMI security issues**:
   - The application uses RMI without security manager for simplicity
   - For production use, consider implementing proper RMI security

### Port Configuration

The application uses port 4800 for RMI registry. If this port is in use:
1. Change the port in `RegistryServiceImpl.java` (line 104)
2. Update the port in `User.java` (line 122)
3. Recompile the project

## File Structure

```
Collaborative-Whiteboard/
├── User.java                 # Main user client with GUI
├── UserInterface.java        # Remote interface for user communication
├── RegistryService.java      # Interface for registry service
├── RegistryServiceImpl.java  # Implementation of registry service
├── build.xml                 # Ant build configuration
├── compile.sh               # Compilation script
├── start-registry.sh        # Registry service launcher
├── start-user.sh            # User client launcher
└── README.md                # This file
```

## Technical Details

- **Technology**: Java RMI, Swing GUI
- **Communication**: Remote Method Invocation (RMI)
- **Threading**: Synchronized collections for thread-safe operations
- **Graphics**: Java 2D Graphics API for drawing operations
- **Network**: TCP/IP for RMI communication

## Development

### Building with Ant
```bash
ant compile          # Compile the project
ant run-registry     # Start registry service
ant run-user         # Start user client
ant clean            # Clean build files
```

### Extending the Application

To add new drawing tools:
1. Add a new button in the `UI()` method
2. Add a new choice value in `actionPerformed()`
3. Implement the drawing logic in `mouseDragged()` and `mouseReleased()`
4. Add the operation to the `notify()` method for synchronization

## License

This project is provided as-is for educational and development purposes.