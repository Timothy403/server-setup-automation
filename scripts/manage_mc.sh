#!/bin/bash

# Simple wrapper for Minecraft Server Management
SERVICE_NAME="minecraft.service"

case "$1" in
    start)
        sudo systemctl start $SERVICE_NAME
        echo "Server starting..."
        ;;
    stop)
        sudo systemctl stop $SERVICE_NAME
        echo "Server stopping..."
        ;;
    status)
        sudo systemctl status $SERVICE_NAME
        ;;
    restart)
        sudo systemctl restart $SERVICE_NAME
        echo "Server restarting..."
        ;;
    logs)
        journalctl -u $SERVICE_NAME -f
        ;;
    *)
        echo "Usage: $0 {start|stop|status|restart|logs}"
        exit 1
esac
