#!/bin/bash
# -------------------------------------------------------------------
# System Resource Usage Monitoring Script
# -------------------------------------------------------------------
# This script monitors CPU, Memory, and Disk usage in real-time and 
# displays an alert if any usage exceeds defined thresholds.
#
# This is a LabEx project that I learned from and was inspired by.
# It helps understand Linux resource monitoring and alert automation.
# 
# -------------------------------------------------------------------

# Define the threshold values for CPU, Memory, and Disk usage (in %)
CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

# Function to send an alert when a threshold is exceeded
send_alert(){
    # $1 - Resource type (CPU, Memory, or Disk)
    # $2 - Current usage value
    echo "$(tput setaf 1)ALERT: $1 usage exceeded threshold! Current value: $2%$(tput sgr0)"
}

# Infinite loop to continuously monitor system resources
while true; do

    # ---------------------------------------------------------------
    # CPU Usage Monitoring
    # ---------------------------------------------------------------
    cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
    cpu_usage=${cpu_usage%.*} # Convert float to integer
    echo "Current CPU usage: $cpu_usage%"

    if ((cpu_usage >= CPU_THRESHOLD)); then
        send_alert "CPU" "$cpu_usage"
    fi

    # ---------------------------------------------------------------
    # Memory Usage Monitoring
    # ---------------------------------------------------------------
    memory_usage=$(free | awk '/Mem/ {printf("%3.1f", ($3/$2) * 100)}')
    echo "Current memory usage: $memory_usage%"
    memory_usage=${memory_usage%.*}

    if ((memory_usage >= MEMORY_THRESHOLD)); then
        send_alert "Memory" "$memory_usage"
    fi

    # ---------------------------------------------------------------
    # Disk Usage Monitoring
    # ---------------------------------------------------------------
    disk_usage=$(df -h / | awk '/\// {print $(NF-1)}')
    disk_usage=${disk_usage%?} # Remove '%' symbol
    echo "Current disk usage: $disk_usage%"

    if ((disk_usage >= DISK_THRESHOLD)); then
        send_alert "Disk" "$disk_usage"
    fi

    # ---------------------------------------------------------------
    # Display current system statistics
    # ---------------------------------------------------------------
    clear
    echo "------------------------------"
    echo "Resource Usage of $(hostname):"
    echo "------------------------------"
    echo "CPU       : $cpu_usage%"
    echo "Memory    : $memory_usage%"
    echo "Disk      : $disk_usage%"
    echo "------------------------------"
    sleep 2
done
