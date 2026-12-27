# BashOps

Three small Bash scripts for looking after a Linux machine. They can run on their own with cron, so you don't have to remember to do it.

| Script | What it does |
|---|---|
| `system_audit.sh` | Saves who's logged in, the last 10 logins, and which ports are open |
| `monitor.sh` | Looks for errors in the system log and warns you if disk or CPU use is high |
| `backup.sh` | Backs up a folder and deletes backups older than 3 days |

## Set up

They use tools that already come with Ubuntu.

```bash
chmod +x *.sh
```

## Check who's on the machine

```bash
./system_audit.sh
cat ~/security_report.txt
```

This is a quick way to notice a login or an open port you don't recognize.

## Check the machine's health

```bash
./monitor.sh
cat monitor_report.txt
```

It warns you when the disk is over 20% full or the CPU is over 70%. The disk limit is low so it's easy to test. For real use, change it to something like 80.

## Back up a folder

```bash
./backup.sh ~/Documents ~/backups
```

The first folder is what you want to back up. The second is where it goes, and it uses `~/backups` if you leave it out.

![Running a backup](img/backup_run.png)

Old backups get deleted for you:

![Deleting an old backup](img/backup_cleanup.png)

To see what's inside a backup:

```bash
tar -tzf ~/backups/backup_*.tar.gz
```

## Run them automatically

Type `crontab -e` and add these lines, with your own username:

```cron
0 * * * * /bin/bash /home/USERNAME/BashOps/system_audit.sh
0 2 * * * /bin/bash /home/USERNAME/BashOps/backup.sh /home/USERNAME/Documents /home/USERNAME/backups
```

That runs the audit every hour and the backup every night at 2 AM.

## My part

This was a team of three. I wrote `backup.sh`.
