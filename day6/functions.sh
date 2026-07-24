#!/bin/bash
# Day 6 - Functions

greet_user() {
    echo "Hello, $1!"
    echo "Welcome to the server."
}

check_service() {
    if systemctl is-active --quiet $1; then
        echo "✅ $1 is running"
    else
        echo "❌ $1 is stopped"
    fi
}

disk_status() {
    USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
    echo "Disk usage: $USAGE%"
    if [ $USAGE -gt 80 ]; then
        echo "⚠️  WARNING: Disk is high!"
    else
        echo "✅ Disk is healthy."
    fi
}

server_report() {
    echo "================================"
    echo "   SERVER REPORT - $(date)"
    echo "================================"
    greet_user "Edzel"
    echo ""
    echo "--- Services ---"
    check_service nginx
    check_service ssh
    check_service cron
    echo ""
    echo "--- Disk ---"
    disk_status
    echo "================================"
}

server_report
