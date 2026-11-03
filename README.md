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
## backup.sh

### Description
This script backs up a folder into a compressed `.tar.gz` file with the date and time in the file name. The backup is saved in a target folder (default `~/backups`). Every time it runs, it also deletes backups that are older than 3 days.

### How to run

First, make the script executable:

```bash
chmod +x backup.sh
```

Run it with the folder to back up and, optionally, the folder to store the backup in:

```bash
./backup.sh ~/testdata ~/backups
```

Sample output:

```
Backup created: /home/elzaloi/backups/backup_2026-11-02_19-49-58.tar.gz
```

**1. Running the script**

![backup_run](img/backup_run.png)

To see what is inside a backup:

```bash
tar -tzf ~/backups/backup_*.tar.gz
```

**2. Backup contents**

![backup_contents](img/backup_contents.png)

### Deleting old backups

The script deletes backups older than 3 days. To test it, I made a fake backup dated 5 days ago and ran the script again:

```bash
touch -d '5 days ago' ~/backups/backup_old.tar.gz
./backup.sh ~/testdata ~/backups
```

Sample output:

```
Backup created: /home/elzaloi/backups/backup_2026-11-02_19-52-19.tar.gz
Deleted old backup: /home/elzaloi/backups/backup_old.tar.gz
```

**3. Old backup deleted**

![backup_cleanup](img/backup_cleanup.png)

### Cron Job Setup

I configured a cron job to run the backup every day at 2:00 AM.

First, open the crontab editor:

```bash
crontab -e
```

```cron
0 2 * * * /bin/bash /home/elzaloi/BashOps/backup.sh /home/elzaloi/testdata /home/elzaloi/backups
```
This means minute 0, hour 2, every day of the month, every month, every day of the week, so it runs once a day at 2:00 AM.

To verify the cron job:

```bash
crontab -l
```

**4. Cron job verification**

![backup_cron](img/backup_cron.png)

### Dependencies
bash, tar, date, find (available on Ubuntu), cron for scheduling.
