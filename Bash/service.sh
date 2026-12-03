#!/usr/bin/env bash

# Usage: ./service.sh [start|stop|restart] [service]
# Example: ./service.sh restart nginx
ACTION="$1"
SERVICE="${2:-nginx}"

# Check if the user provided an action
if [ -z "$ACTION" ]; then
    echo "Error: No action provided." >&2
    echo "Usage: $0 [start|stop|restart] [service]" >&2
    exit 1
fi

case "$ACTION" in
    start)
        echo "Starting $SERVICE..."
        sudo systemctl start "$SERVICE"
        ;;
    stop)
        echo "Stopping $SERVICE..."
        sudo systemctl stop "$SERVICE"
        ;;
    restart)
        echo "Restarting $SERVICE..."
        sudo systemctl restart "$SERVICE"
        ;;
    *)
        echo "Error: Unknown action '$ACTION'." >&2
        echo "Usage: $0 [start|stop|restart] [service]" >&2
        exit 1
        ;;
esac

echo "Done."