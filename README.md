
# Bash Scripting Practical Projects

## Introduction

This project demonstrates how Bash scripting can be used
to automate common Linux system administration tasks.

The assignment involved researching 10 problems that Bash
scripting can solve and selecting 3 problems to implement
as working scripts.

## Top 10 Problems Bash Scripting Can Solve

1. Automated file and directory backups
2. Disk space monitoring
3. System health monitoring
4. Log file analysis
5. User account management
6. File cleanup and maintenance
7. Application and service monitoring
8. Automated software installation
9. Network connectivity testing
10. Scheduled task automation

## Selected Projects

### 1. Linux System Health Monitor

File: `system-health-monitor/system_health.sh`

Checks:
- System uptime
- Memory usage
- Disk usage
- CPU load
- Disk usage threshold warning

### 2. Automated Backup Script

File: `automated-backup/backup.sh`

Features:
- Checks whether the source directory exists
- Creates a backup destination
- Generates a timestamped compressed archive
- Reports backup success or failure

### 3. Linux Log Error Analyzer

File: `log-analyzer/log_analyzer.sh`

Features:
- Searches log files for ERROR and FAILED entries
- Counts matching entries
- Displays the matching log lines
- Saves results to a report file

## Requirements

- Linux or Ubuntu
- Bash
- Standard Linux command-line utilities

## How to Run

Make each script executable:

```bash
chmod +x system-health-monitor/system_health.sh
chmod +x automated-backup/backup.sh
chmod +x log-analyzer/log_analyzer.sh
```

Run the scripts:

```bash
./system-health-monitor/system_health.sh
```

```bash
./automated-backup/backup.sh
```

```bash
./log-analyzer/log_analyzer.sh
```

## Testing

The scripts were tested in Ubuntu running under WSL2.

The backup script was tested using a sample directory
and created a timestamped compressed archive.

The log analyzer was tested using a sample log file
containing three ERROR or FAILED entries.

## Author

Bash Scripting Practical Assignment
