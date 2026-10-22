# BashOps
A Bash-based Ubuntu Server automation toolkit for security auditing, automated backups, log monitoring, and system health checks.

## monitor.sh

### Description
Searches /var/log/syslog for "failed" and "error" entries, checks disk usage (warns above 20%) and CPU usage (warns above 70%), and saves all results to monitor_report.txt.

### How to run
chmod +x monitor.sh
sudo ./monitor.sh
cat monitor_report.txt

### Cron setup (optional)
crontab -e
0 * * * * cd /home/USERNAME/project && sudo ./monitor.sh >> monitor_cron.log 2>&1
(Runs every hour. Use absolute paths, and replace USERNAME and project with your own.)

### Dependencies
bash, grep, awk, sed, df, top (pre-installed on Ubuntu)

### Sample output

**1. Normal run: disk 3% (below 20%, no disk warning), 23 failed/error entries**
![disk_log](img/disk_log.png)

**2. CPU warning under load**
![cpu_warning](img/cpu_warning.png)

**3. Disk warning (temporary copy, threshold 1%)**
![disk_warning](img/disk_warning.png)
