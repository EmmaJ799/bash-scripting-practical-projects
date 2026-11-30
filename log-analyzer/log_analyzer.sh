
#!/bin/bash

# Linux Log Error Analyzer
# Purpose: Find and count errors in a log file.

LOG_FILE="$HOME/bash-scripting-practical-projects/log-analyzer/sample.log"
REPORT="$HOME/bash-scripting-practical-projects/log-analyzer/error_report.txt"

echo "================================"
echo "       LINUX LOG ANALYZER"
echo "================================"

# Check whether the log file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "ERROR: Log file not found."
    exit 1
fi

# Search for ERROR or FAILED entries
grep -Ei "ERROR|FAILED" "$LOG_FILE" > "$REPORT"

# Count matching entries
ERROR_COUNT=$(grep -Eic "ERROR|FAILED" "$LOG_FILE")

echo ""
echo "---- MATCHING LOG ENTRIES ----"

if [ "$ERROR_COUNT" -gt 0 ]; then
    cat "$REPORT"
else
    echo "No errors or failures found."
fi

echo ""
echo "Total errors/failures found: $ERROR_COUNT"
echo "Report saved to: $REPORT"
echo "Log analysis completed."
