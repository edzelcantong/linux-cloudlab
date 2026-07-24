#!/bin/bash
# Health check script - runs on schedule via cron

LOGFILE=~/cloudlab/day6/health.log

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> $LOGFILE
}

log "=== Health Check Started ==="

# Check disk
USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
log "Disk usage: $USAGE%"

# Check services
for service in nginx ssh cron; do
    if systemctl is-active --quiet $service; then
        log "✅ $service is running"
    else
        log "❌ $service is STOPPED"
    fi
done

log "=== Health Check Complete ==="
