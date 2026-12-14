#!/bin/sh

case "$1" in
    start)
        echo "Starting Watchdog..."
        /usr/bin/wdt_autostart &
        ;;
    stop)
        echo "Stopping Watchdog..."
        pid=$(ps | grep wdt_autostart | grep -v grep | awk '{print $1}')
        if [ -n "$pid" ]; then
            kill $pid
            echo "Watchdog stopped."
        else
            echo "Watchdog is not running."
        fi
        ;;
    *)
        echo "Usage: $0 {start|stop}"
        exit 1
        ;;
esac

exit 0