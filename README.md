# Linux Server Monitoring and Alerting Automation System

## Project Overview

A Linux-based system monitoring and automation project developed using Bash scripting on CentOS Linux 9.

The project monitors important system resources, checks service and network status, analyzes log files, generates system health reports, and identifies high resource utilization through threshold-based alerts.

## Features

- **CPU Monitoring:** Tracks CPU utilization and generates warnings when usage reaches 80%.
- **Memory Monitoring:** Monitors RAM utilization and identifies high memory usage.
- **Disk Monitoring:** Checks filesystem disk usage and generates warnings at 80%.
- **Log Analysis:** Counts ERROR, WARNING, and INFO messages from log files.
- **Process Monitoring:** Identifies the top 10 CPU-consuming and memory-consuming processes.
- **Service Monitoring:** Checks the status of SSH, Cron, and Firewall services.
- **Network Monitoring:** Checks gateway and internet connectivity, network interface status, and RX/TX errors.
- **Automated Reports:** Generates timestamp-based system health reports.
- **Cron Automation:** Supports scheduled execution of the system monitoring script.

## Technologies Used

- CentOS Linux 9
- Bash Shell Scripting
- Linux Commands and Utilities
- Git and GitHub
- VS Code Remote SSH
- Cron Job Scheduling

## Project Structure

```text
linux-system-monitoring-project/
│
├── config/
├── logs/
│   ├── system_monitor.log
│   └── app.log
│
├── reports/
│
├── scripts/
│   ├── system_monitor.sh
│   ├── log_analyzer.sh
│   ├── process_monitor.sh
│   ├── service_monitor.sh
│   ├── network_monitor.sh
│   └── generate_report.sh
│
└── README.md
```

## Installation and Setup

Clone the repository:

```bash
git clone https://github.com/HarshSahu-rbu/linux-system-monitoring-project.git
```

Navigate to the project directory:

```bash
cd linux-system-monitoring-project
```

Give execution permission to scripts:

```bash
chmod +x scripts/*.sh
```

## How to Run

Run system monitoring:

```bash
./scripts/system_monitor.sh
```

Run log analysis:

```bash
./scripts/log_analyzer.sh
```

Monitor processes:

```bash
./scripts/process_monitor.sh
```

Monitor services:

```bash
./scripts/service_monitor.sh
```

Monitor network:

```bash
./scripts/network_monitor.sh
```

Generate system health report:

```bash
./scripts/generate_report.sh
```

## Automated Monitoring

The system monitoring script can be scheduled using Cron.

Example: Execute monitoring every five minutes.

```bash
*/5 * * * * /home/harsh/linux-monitoring-project/scripts/system_monitor.sh
```

Update the path according to your project directory.

## Learning Outcomes

Through this project, I gained practical experience in:

- Linux system administration fundamentals.
- Bash scripting and functions.
- CPU, memory, and disk monitoring.
- Process and service management.
- Network troubleshooting.
- Log analysis and error identification.
- Cron job scheduling.
- Git and GitHub version control.

## Project Repository

GitHub: https://github.com/HarshSahu-rbu/linux-system-monitoring-project

**Project Status:** Core implementation completed.
