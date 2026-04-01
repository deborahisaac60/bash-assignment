#!/bin/bash

# =============================================
# file_manager.sh - Simple file manager
# =============================================

# Create logs directory if it doesn't exist
mkdir -p logs

# Log file
LOG_FILE="logs/file_manager.log"
timestamp=$(date '+%Y-%m-%d %H:%M:%S')

# Function to log actions
log_action() {
    echo "[$timestamp] $1" >> "$LOG_FILE"
}

echo "=== File Manager Tool ==="

# Check if at least one argument is provided
if [ $# -lt 1 ]; then
    echo "Usage:"
    echo "  ./file_manager.sh create <filename>"
    echo "  ./file_manager.sh delete <filename>"
    echo "  ./file_manager.sh list"
    echo "  ./file_manager.sh rename <oldname> <newname>"
    log_action "ERROR: No command provided"
    exit 1
fi

command=$1

case $command in
    create)
        if [ $# -ne 2 ]; then
            echo "Usage: ./file_manager.sh create <filename>"
            log_action "ERROR: Invalid create usage"
            exit 1
        fi
        filename=$2
        
        if [ -f "$filename" ]; then
            echo "Error: File '$filename' already exists. Not overwriting."
            log_action "ERROR: Attempted to overwrite existing file '$filename'"
        else
            touch "$filename"
            echo "✅ File '$filename' created successfully."
            log_action "Created file: $filename"
        fi
        ;;

    delete)
        if [ $# -ne 2 ]; then
            echo "Usage: ./file_manager.sh delete <filename>"
            log_action "ERROR: Invalid delete usage"
            exit 1
        fi
        filename=$2
        
        if [ -f "$filename" ]; then
            rm "$filename"
            echo "✅ File '$filename' deleted successfully."
            log_action "Deleted file: $filename"
        else
            echo "Error: File '$filename' does not exist."
            log_action "ERROR: Tried to delete non-existent file '$filename'"
        fi
        ;;

    list)
        echo "Files in current directory:"
        ls -l
        log_action "Listed files in directory"
        ;;

    rename)
        if [ $# -ne 3 ]; then
            echo "Usage: ./file_manager.sh rename <oldname> <newname>"
            log_action "ERROR: Invalid rename usage"
            exit 1
        fi
        oldname=$2
        newname=$3
        
        if [ -f "$oldname" ]; then
            mv "$oldname" "$newname"
            echo "✅ File '$oldname' renamed to '$newname' successfully."
            log_action "Renamed '$oldname' to '$newname'"
        else
            echo "Error: File '$oldname' does not exist."
            log_action "ERROR: Tried to rename non-existent file '$oldname'"
        fi
        ;;

    *)
        echo "Error: Unknown command '$command'"
        echo "Supported commands: create, delete, list, rename"
        log_action "ERROR: Unknown command '$command'"
        exit 1
        ;;
esac

echo ""
echo "✅ Action logged to $LOG_FILE"
