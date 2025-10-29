#!/bin/bash

LOG_FILE="/var/log/audit_summary.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "=== Audit Log - $DATE ===" >> $LOG_FILE

# Log login terakhir (lastlog)
echo "--- Last Login ---" >> $LOG_FILE
lastlog >> $LOG_FILE

# Log gagal login dari journalctl
echo "--- Failed Login Attempts ---" >> $LOG_FILE
journalctl _COMM=sshd | grep "Failed password" >> $LOG_FILE

echo "=== End of Audit ===" >> $LOG_FILE
echo "" >> $LOG_FILE
