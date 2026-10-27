# BashOps
A Bash based Ubuntu Server automation toolkit for security auditing, automated backups, log monitoring, and system health checks.
CSE 411 — Project 1: Secure System Automation Using Bash

## system_audit.sh

### Description
This script checks currently logged-in users, recent login history, and listening network ports using Bash commands. All the information is saved in a file called `security_report.txt`. I also set up a cron job to run the script automatically every hour.

### How to run

First, make the script executable:

```bash
chmod +x system_audit.sh
```

Run the script in Ubuntu using Multipass:

```bash
multipass exec -n cse-411 -- sudo -u teammate bash /home/teammate/BashOps/system_audit.sh
```

**1. Running the script**

![audit_run](img/audit_run.png)

### Security Audit Report

To view the report:

```bash
multipass exec -n cse-411 -- sudo -u teammate cat /home/teammate/security_report.txt
```
The report displays logged-in users, the last 10 login records, and listening network ports.

**2. Generated security report**

![audit_report](img/audit_report.png)

### Cron Job Setup

I configured a cron job to automatically run the security audit every hour.

First, open the crontab editor:

```bash
multipass exec -n cse-411 -- sudo -u teammate crontab -e
```

```cron
0 * * * * /bin/bash /home/teammate/BashOps/system_audit.sh
```
This schedules the script to run at the beginning of every hour.

To verify the cron job:
```bash
multipass exec -n cse-411 -- sudo -u teammate crontab -l
```
**3. Cron job verification**

![audit_cron](img/audit_cron.png)
### Dependencies
bash, who, last, ss, date (available on Ubuntu).

## monitor.sh

### Description
Searches /var/log/syslog for "failed" and "error" entries, checks disk usage (warns above 20%) and CPU usage (warns above 70%), and saves all results to monitor_report.txt.

### How to run
```bash
chmod +x monitor.sh
sudo ./monitor.sh
cat monitor_report.txt
```

### Cron setup (optional)
```bash
crontab -e
0 * * * * cd /home/USERNAME/project && sudo ./monitor.sh >> monitor_cron.log 2>&1
(Runs every hour. Use absolute paths, and replace USERNAME and project with your own.)
```

### Dependencies
`bash`, `grep`, `awk`, `sed`, `df`, `top` (pre-installed on Ubuntu)

### Sample output

**1. Normal run: disk 3% (below 20%, no disk warning), 23 failed/error entries**
![disk_log](img/disk_log.png)

**2. CPU warning under load**
![cpu_warning](img/cpu_warning.png)

**3. Disk warning (temporary copy, threshold 1%)**
![disk_warning](img/disk_warning.png)
