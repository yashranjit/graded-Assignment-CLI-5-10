#!/bin/bash

# 1. Validate argument
if [ $# -ne 1 ]; then
    echo "Error: Please provide the log file name as an argument."
    exit 1
fi

logfile="$1"

# 2. Validate file existence
if [ ! -r "$logfile" ]; then
    echo "Error: File '$logfile' does not exist or is not readable."
    exit 1
fi

# 3. Count entries
total_entries=$(wc -l < "$logfile")
info_count=$(grep -c "INFO" "$logfile")
warn_count=$(grep -c "WARNING" "$logfile")
error_count=$(grep -c "ERROR" "$logfile")

# 4. Display to console
echo "Log Analysis Report"
echo "-------------------"
echo "Total Entries: $total_entries"
echo "INFO: $info_count"
echo "WARNING: $warn_count"
echo "ERROR: $error_count"

# 5. Most recent ERROR
echo ""
echo "Most Recent Error:"
grep "ERROR" "$logfile" | tail -n 1

# 6. Generate Report File
current_date=$(date +%F)
report_file="logsummary_${current_date}.txt"

{
    echo "Log Summary Report - Date: $current_date"
    echo "Total Entries: $total_entries"
    echo "INFO: $info_count | WARNING: $warn_count | ERROR: $error_count"
} > "$report_file"

echo ""
echo "Report generated: $report_file"
