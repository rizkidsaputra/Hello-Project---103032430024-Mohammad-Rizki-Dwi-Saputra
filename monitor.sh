#!/bin/bash

LOG_FILE="/var/log/sysmon.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

# Cek CPU usage (ambil nilai idle dari top)
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d'.' -f1)
CPU_USAGE=$((100 - CPU_IDLE))

# Cek memory usage
MEM_USAGE=$(free -h | grep Mem | awk '{print $3 "/" $2}')

# Cek disk usage
DISK_USAGE=$(df -h / | tail -1 | awk '{print $5}')

# Tulis ke log
echo "[$DATE] CPU: ${CPU_USAGE}% | Mem: $MEM_USAGE | Disk: $DISK_USAGE" >> $LOG_FILE

# Tambah peringatan jika CPU > 70%
if [ $CPU_USAGE -gt 70 ]; then
    echo "[$DATE] WARNING: CPU usage is above 70%!" >> $LOG_FILE
fi
