Step 30: Ab 4 screenshots upload karo. Agar abhi tak nahi liye, to pehle lo (terminal mein ye 4 commands chalao, har ek ka alag screenshot):

crontab -l
cat ~/monitoring-project/monitor.log
sudo ufw status
systemctl status nginx

Naam rakho: cron.png, monitor-log.png, ufw.png, nginx-recovery.png.



# Linux Server Monitoring and Automation

Bash scripts, cron jobs, log rotation and a firewall set up on an Ubuntu server running on AWS EC2.

## What I built
- A disk usage check script that logs an alert when usage goes above 80%
- A CPU and memory check script that logs an alert when either goes above 80%
- A user creation script that creates a user, sets safe home folder permissions and writes an audit log
- Cron jobs that run the checks every 5 minutes
- Log rotation with logrotate so log files do not fill the disk
- A UFW firewall that allows only SSH (22) and HTTP (80)
- A planned Nginx outage that I debugged and fixed with systemctl and journalctl

## Tools
Ubuntu (AWS EC2), Bash, cron, logrotate, UFW, systemctl, journalctl, Nginx

## Files
| File | Purpose |
|------|---------|
| `disk_check.sh` | Checks disk usage, logs an alert above 80% |
| `resource_check.sh` | Checks CPU and memory, logs an alert above 80% |
| `create_user.sh` | Creates a user and writes an audit log (needs sudo) |
| `logrotate-monitoring-project.conf` | Weekly log rotation, keeps 4 compressed copies |
| `crontab.txt` | The cron schedule used on the server |

## Steps and commands
1. Wrote the check scripts and made them executable: `chmod +x disk_check.sh`
2. Tested the alert by running a copy with the threshold set to 1%, which wrote an ALERT line to `alerts.log`
3. Scheduled both checks every 5 minutes with `crontab -e` (`*/5 * * * *`)
4. Created a test user with `sudo ./create_user.sh testuser` and verified it with `id testuser`
5. Added a logrotate config in `/etc/logrotate.d/` and tested it with `sudo logrotate -d`
6. Allowed SSH and HTTP in UFW before enabling it:
   - `sudo ufw allow 22/tcp`
   - `sudo ufw allow 80/tcp`
   - `sudo ufw enable`
7. Stopped Nginx on purpose (`sudo systemctl stop nginx`), found the cause with `systemctl status nginx` and `sudo journalctl -u nginx -n 10 --no-pager`, then fixed it with `sudo systemctl start nginx`

## Problems and fixes
**1. Logrotate skipped my log files**
`logrotate -d` showed: "skipping because parent directory has insecure permissions". The folder was group-writable. I fixed it by adding `su ubuntu ubuntu` to the logrotate config, and the error went away.

**2. Website down (Nginx stopped)**
- Problem: the website stopped opening in the browser.
- How I found it: `systemctl status nginx` showed the service was not running, and `journalctl` showed it was stopped normally (not a crash).
- Fix: `sudo systemctl start nginx`, and the site came back.

## Screenshots
**Cron jobs**
![cron](screenshots/cron.png)

**Monitoring log**
![monitor log](screenshots/monitor-log.png)

**Firewall status**
![ufw](screenshots/ufw.png)

**Nginx recovery**
![nginx recovery](screenshots/nginx-recovery.png)

## Notes
- The server runs in UTC. 02:00 UTC is 07:30 IST.
- The ALERT lines in `alerts.log` came from my testing (a low test threshold and a CPU spike while I was working on the server).

## What I learned
- Writing Bash scripts that check disk, CPU and memory
- Scheduling jobs with cron and checking that they actually run
- Managing logs with logrotate and fixing its permission error
- Setting up a firewall safely (allow SSH first, then enable) to avoid locking myself out
- Debugging a service outage with systemctl and journalctl
