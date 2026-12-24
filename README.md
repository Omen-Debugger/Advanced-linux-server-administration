A hands-on Linux system administration project covering 10 practical modules, from user and group management to networking, security, and firewall administration.

## Project Overview

This project demonstrates practical Linux administration skills through real-world tasks, Bash automation, systemd services, scheduled jobs, monitoring, backup management, and security auditing.

The project was completed on an Ubuntu Linux server and documents practical experience with Linux command-line tools, system administration, troubleshooting, and automation.

## Project Highlights

- Managed Linux users, groups, permissions, and ownership.
- Monitored processes, system services, logs, and storage.
- Automated backups using Bash and systemd timers.
- Scheduled recurring tasks using Cron.
- Built network and disk monitoring scripts.
- Configured UFW firewall rules and Nextcloud HTTPS.
- Installed and verified Fail2ban SSH protection.
- Documented system and user security audits.

## Technologies Used

- Ubuntu Linux 26.04 LTS
- Bash Shell Scripting
- Linux Command Line
- systemd
- Cron
- Git and GitHub
- UFW
- Fail2ban
- Nextcloud Snap

## Project Structure

```text
advanced-linux-server-administration/
├── README.md
├── .gitignore
├── scripts/
│   ├── backup.sh
│   ├── cron/
│   │   └── cron-test.sh
│   ├── disk-usage-monitor.sh
│   ├── network-monitor.sh
│   ├── permission-audit.sh
│   ├── process-monitor.sh
│   └── user-group-info.sh
├── systemd/
│   └── devops-lab.service
└── docs/
    ├── output/
    └── permissions-lab/
```

## Modules

1. Linux User and Group Management
2. File Permissions and Ownership
3. Process Monitoring and Management
4. Linux Service Management
5. Log Analysis and Management
6. Automated Backup Management
7. Cron Job Scheduling
8. Disk and Storage Management
9. Network Administration
10. Linux Security and Firewall Management

## Module 1: Linux User and Group Management

### Practical Tasks Completed

- Inspected Linux user and group information.
- Created and inspected Linux user accounts.
- Verified existing Linux groups.
- Added a user to a supplementary group.
- Verified group membership using `id` and `getent`.
- Created a Bash script to display user and group information.
- Generated an execution report.

### Project Files

- Script: `scripts/user-group-info.sh`
- Report: `docs/output/user-group-report.txt`

### Commands Practiced

`whoami`, `id`, `groups`, `groupadd`, `adduser`, `usermod`, `getent`, `chmod`, `tee`.

## Module 2: Linux File Permissions and Ownership

### Tasks Completed

- Practised Linux file permissions using chmod.
- Changed file ownership using chown.
- Changed group ownership using chgrp.
- Inspected file metadata using stat.
- Explored Access Control Lists using getfacl.
- Tested file access using sudo -u.
- Understood directory read, write and execute permissions.
- Practised default permissions using umask.
- Compared umask 0002 and 0027.
- Created an automated permission audit script.

### Script

- [Permission Audit Script](scripts/permission-audit.sh)

### Audit Report

- [Permission Audit Report](docs/output/permission-audit.txt)

### Commands Practiced

chmod, chown, chgrp, stat, getfacl, ls -l, umask, sudo -u

## Module 3: Linux Process Monitoring and Management

### Tasks Completed
- Monitor processes using ps and ps aux
- Identify process IDs (PID) and parent process IDs (PPID)
- Monitor processes using top
- Understand Linux process states
- Start and terminate background processes
- Manage foreground and background jobs using bg and fg
- Suspend and resume processes using signals
- Monitor CPU and memory utilization
- Identify resource-intensive processes

### Automation Script
- `scripts/process-monitor.sh`

### Generated Report
- `docs/output/process-monitor-report.txt`

### Commands Practiced
- ps, pgrep, pstree, top
- free, uptime
- kill, bg, fg, jobs
- chmod, sleep
- SIGTERM, SIGSTOP, SIGCONT

## Module 4: Linux Service Management

Created a custom systemd unit, `devops-lab.service`, to practice
starting, stopping, restarting, and inspecting services.

- Unit file: `systemd/devops-lab.service`
- Verified that restarting changed the process PID.
- Confirmed stop and start events in the journal.
- Stopped the lab service after testing.

### Commands used

```bash
sudo systemctl daemon-reload
sudo systemctl start devops-lab
systemctl status devops-lab --no-pager
sudo systemctl restart devops-lab
sudo journalctl -u devops-lab --no-pager -n 10
sudo systemctl stop devops-lab
systemctl is-active devops-lab
```
## Module 5: Log Analysis and Management

### Checks performed
- Reviewed boot warnings, errors, and SSH service logs.
- Checked journal disk usage and kernel logs for filesystem or I/O errors.
- Verified the active system and user journals.

### Results
- Active system and user journals: PASS.
- Four older `.journal~` files failed verification and were left untouched.

### Evidence
[Journal verification report](docs/output/journal-verification.txt)


## Module 6: Automated Backup Management

### Tasks Completed
- Created `scripts/backup.sh` to archive the README, scripts, and documentation.
- Excluded Git metadata and generated backups from the archive.
- Verified archive contents using `tar -tzf`.
- Restored `README.md` to a temporary directory and confirmed an exact match using `diff -s`.
- Ignored the `backups/` directory in Git.

### Run the Backup

```bash
./scripts/backup.sh
```

### Systemd Automation
- Created a user-level systemd oneshot service.
- Created a systemd timer scheduled daily at 02:00 UTC.
- Enabled persistent execution for missed schedules.
- Tested the service manually and confirmed `status=0/SUCCESS`.
- Verified timer scheduling using `systemctl list-timers`.
- Reviewed execution logs using `journalctl`.

## Module 7: Cron Job Scheduling

### Tasks Completed
- Verified Cron installation and service status.
- Created `scripts/cron/cron-test.sh` to record execution timestamps.
- Configured a user crontab to execute the script every minute for testing.
- Verified automatic execution through timestamp logs.
- Updated the schedule to run daily at 02:00 UTC (07:30 AM IST).
- Saved Cron configuration and execution evidence.

### Execution Evidence
- `docs/output/cron-test.log`
- `docs/output/cron-scheduling-report.txt`

### Cron Configuration

```cron
0 2 * * * /home/vedant/devops-project/advanced-linux-server-administration/scripts/cron/cron-test.sh

```
## Module 8: Disk and Storage Management

### Tasks Completed
- Inspected disk devices, partitions, filesystems, and mount points using `lsblk`, `fdisk`, `findmnt`, and `df`.
- Analyzed LVM physical volumes, volume groups, and logical volumes using `pvs`, `vgs`, and `lvs`.
- Investigated directory storage usage with `du`.
- Identified large files and analyzed Snap package storage.
- Inspected inode, RAM, and swap usage.
- Created `scripts/disk-usage-monitor.sh` to monitor root filesystem usage.
- Tested both normal and warning conditions using an 80% threshold.
- Avoided modifying partitions or manually deleting system files.

### Execution
```bash
./scripts/disk-usage-monitor.sh
```


### Evidence
- `docs/output/disk-storage-report.txt`
- `scripts/disk-usage-monitor.sh`



## Module 9: Network Administration

### Tasks Completed
- Inspected network interfaces and IP addresses using `ip`.
- Analyzed routing tables and identified the default gateway.
- Tested gateway and internet connectivity using `ping`.
- Verified DNS resolution using `getent` and `resolvectl`.
- Inspected DNS resolver configuration.
- Identified listening TCP and UDP ports using `ss`.
- Investigated Apache and Nextcloud Snap services.
- Tested HTTP connectivity using `curl`.
- Inspected the network neighbour table using `ip neigh`.
- Analyzed network interface statistics using `ip -s link`.
- Created a Bash network monitoring script.
- Automated gateway, internet, DNS and HTTP availability checks.
- Successfully verified all four monitoring checks.

### Execution
```bash
./scripts/network-monitor.sh
```


### Execution Evidence
- `scripts/network-monitor.sh`
- `docs/output/network-monitor-report.txt`

## Module 10: Linux Security and Firewall Management

### User and Group Security Audit
- Audited Alice, Bob, and devuser01 accounts.
- Verified password lock and account status.
- Inspected UID and supplementary group membership.
- Checked sudo privileges.
- Inspected running processes.
- Audited user-specific Cron jobs.
- Reviewed home directory contents.
- Verified file ownership and group ownership.
- Reviewed developers group membership.
- Documented security decisions and recommendations.

### Firewall and Service Security
- Inspected UFW firewall defaults and active rules.
- Restricted Nextcloud HTTP and HTTPS access to the LAN subnet.
- Generated and activated a self-signed HTTPS certificate.
- Verified Apache listeners on ports 80 and 443.
- Tested HTTPS connectivity and received HTTP 200 OK.
- Installed and verified the Fail2ban service.
- Verified the active SSH protection jail.
- Reviewed Fail2ban retry, monitoring, and ban durations.
- Audited effective SSH authentication settings.
- Preserved existing SSH access during security hardening.

### Security Audit Reports
- `docs/output/user-security-audit.txt`
- `docs/output/system-security-audit.txt`

## Project Status

Completed

## Author

Vedant

**Focus:** Linux | Bash Scripting | DevOps Engineering
