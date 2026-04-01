#!/bin/bash

# =============================================
# system_check.sh - System monitoring script
# =============================================

# Create logs directory if it doesn't exist
mkdir -p logs

echo "=== System Check Report ==="
echo "Generated on: $(date)"
echo "====================================="

# Disk usage
echo "Disk Usage:"
df -h
echo ""

# Check if any disk is over 80% usage
echo "Disk Usage Warnings:"
df -h | tail -n +2 | while read line; do
    usage=$(echo "$line" | awk '{print $5}' | tr -d '%')
    if [ "$usage" -gt 80 ]; then
        echo "⚠️  WARNING: $line"
    fi
done
echo ""

# Memory usage
echo "Memory Usage:"
free -m
echo ""

# CPU load
echo "CPU Load (uptime):"
uptime
echo ""

# Total running processes
total_processes=$(ps aux | wc -l)
echo "Total running processes: $total_processes"
echo ""

# Top 5 memory-consuming processes
echo "Top 5 Memory Consuming Processes:"
ps aux --sort=-%mem | head -n 6
echo ""

# Save full report to dated log file
date_str=$(date '+%Y-%m-%d')
log_file="logs/system_report_${date_str}.log"

{
    echo "=== System Check Report ==="
    echo "Generated on: $(date)"
    echo "====================================="
    echo "Disk Usage:"
    df -h
    echo ""
    echo "Memory Usage:"
    free -m
    echo ""
    echo "CPU Load:"
    uptime
    echo ""
    echo "Total running processes: $total_processes"
    echo ""
    echo "Top 5 Memory Consuming Processes:"
    ps aux --sort=-%mem | head -n 6
} > "$log_file"

echo "✅ System report saved to: $log_file"
