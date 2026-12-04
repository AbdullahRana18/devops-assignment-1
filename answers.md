# DevOps Assignment 1

**Student Name:** Abdullah Rana  
**Roll Number:** 15341  
**Section/Course:** DevOps Fall 2026  
**Partner Name:** Muhammad Ahmed  
**Partner Roll Number:** 15437  

**GitHub Repository:** https://github.com/AbdullahRana18/devops-assignment-1

**Pull Request:** https://github.com/Muhammadsiddiqui07/DevOps_Assignment-01/pull/2

---
# Part 1: DevOps Concepts

### Question 1: Problems in the Company Setup

**1. Slow Releases:** Operations deploys software only once every three months. DevOps solves this problem by releasing small changes more frequently.

**2. Poor Collaboration:** Developers and Operations blame each other when a release fails. DevOps brings both teams together to share responsibility and solve problems as one team.

### Question 2: Eight Stages of DevOps Lifecycle

1. Plan: GitHub Issues
2. Code: Git
3. Build: GitHub Actions
4. Test: pytest
5. Release: Docker
6. Deploy: Kubernetes
7. Operate: Ansible
8. Monitor: Prometheus

### Question 3: Five CALMS Pillars

1. **Culture:** Developers and Operations work together as one team.
2. **Automation:** Use automated tests to check code.
3. **Lean:** Remove unnecessary steps from the workflow.
4. **Measurement:** Measure deployment time and failures.
5. **Sharing:** Share knowledge and documentation with the team.

### Question 4: DORA Metrics and Three Ways

**(a) Four DORA Metrics**

**Speed Metrics:**
1. Deployment Frequency
2. Lead Time for Changes

**Stability Metrics:**
1. Change Failure Rate
2. Mean Time to Restore (MTTR)

**(b) Three Ways**

1. An automated test that fails a push within minutes: **Feedback**
2. A blameless review after an outage: **Continual Learning**
3. Releasing small changes every day: **Flow**
## Part 2: Linux Command Line

### Task 1: Directory Creation

Created the following directories:

- `~/assignment/linux/data/reports`
- `~/assignment/linux/data/archive`

Command used:

```bash
mkdir -p ~/assignment/linux/data/reports
mkdir -p ~/assignment/linux/data/archive
```

### Task 2: File Permissions

Created `report.txt` and `run.sh` and assigned permissions using numeric chmod.

```bash
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l report.txt run.sh
```

Results:

- `report.txt`: `-rw-r-----` (640)
- `run.sh`: `-rwxr-xr--` (754)

Explanation:

- 640: Owner can read and write, group can read, others have no permissions.
- 754: Owner can read, write and execute, group can read and execute, others can only read.

### Task 3: Log File Analysis

Created `server.log` using the `printf` command.

Commands used:

```bash
grep -c "ERROR" server.log
grep -c "WARN" server.log
grep "ERROR" server.log | grep "disk"
```

Results:

- Total ERROR lines: 5
- Total WARN lines: 2
- Lines containing both ERROR and disk: 3

### Task 4: Background Processes

Started two background processes using:

```bash
sleep 600 &
```

Used `ps` to find their process IDs.

- First process PID: 5845
- Second process PID: 5872

Stopped the first process using `kill` and the second process using `kill -9`.

Explanation:

- `kill` sends SIGTERM, allowing a process to terminate normally.
- `kill -9` sends SIGKILL, forcing the process to terminate immediately.

### Task 5: User and Groups

Commands used:

```bash
whoami
groups
sudo whoami
```

Results:

- Current user: `abdullah_rana`
- Groups: `abdullah_rana adm cdrom sudo dip plugdev users`
- `sudo whoami` returned `root`.

Explanation:

`sudo` runs a command with administrative privileges. The root user is the superuser with full system permissions.

# Part 3: Git and GitHub

### Task 1: Initialize Git Repository and Configure User

Initialized the repository using `git init -b main` and configured my Git username and email.

Commands:

```bash
git init -b main
git config user.name "Abdullah Rana"
git config user.email "the.abdullah.1829@gmail.com"
git config user.name
git config user.email
```

Output:

```text
Abdullah Rana
the.abdullah.1829@gmail.com
```

### Task 2: Create Files and Configure .gitignore

Created README.md, answers.md and .gitignore. The .gitignore file contains:

```text
*.log
tmp/
.env
```

Created server.log, tmp/ with a file inside, and .env to test ignored files.

Command:

```bash
git status --short --ignored
```

Output:

```text
!! .env
!! server.log
!! tmp/
```

These files are ignored by Git and are not included in normal staging.

Initial commit:

```text
c1dacda Initial project setup
```

### Task 3: Edit, Stage and Commit README

Edited README.md and checked Git status.

Commands:

```bash
echo "This repository contains my DevOps Assignment 1 work." >> README.md
git status
git add README.md
git status
git commit -m "Document Git workflow in README"
git push origin main
```

Before staging, Git showed:

```text
Changes not staged for commit:
        modified:   README.md
```

After staging, Git showed:

```text
Changes to be committed:
        modified:   README.md
```

Commit result:

```text
[main 44ec109] Document Git workflow in README
1 file changed, 1 insertion(+)
```

Explanation:

- Working Directory: The file is edited here.
- Staging Area: `git add` moves the changes here.
- Repository: `git commit` saves the changes in Git history.

### Task 4: Connect GitHub Remote and Push

Added the GitHub repository as origin using SSH and pushed the main branch.

Remote URL:

```text
origin  git@github-abdullah18:AbdullahRana18/devops-assignment-1.git (fetch)
origin  git@github-abdullah18:AbdullahRana18/devops-assignment-1.git (push)
```

Commands:

```bash
git remote -v
git log --oneline
git push origin main
```

The repository contains more than four commits, and the main branch is pushed to GitHub.

Current branch: `main`
# Part 5: Apache, Environment Variables and SSH

### Task 1: Install and Manage Apache

Installed Apache and checked its service status.

Commands:

```bash
sudo apt install apache2
sudo systemctl stop apache2
sudo systemctl start apache2
sudo systemctl enable apache2
sudo systemctl is-enabled apache2
sudo systemctl status apache2 --no-pager
journalctl -u apache2 --since today --no-pager
```

Output:

```text
enabled
Active: active (running)
```

Apache was successfully enabled and started. The journal showed Apache start messages.

### Task 2: Environment Variables

Set the environment variable in the terminal:

```bash
export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV
```

Output:

```text
staging
```

In a new terminal, the variable was empty because a temporary exported variable belongs to the current shell session and is not automatically available in a new terminal.

### Task 3: SSH and SCP

Started the SSH service and generated a separate SSH key for localhost.

Commands:

```bash
sudo service ssh start
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_localhost
ssh-copy-id -i ~/.ssh/id_ed25519_localhost.pub localhost
ssh -i ~/.ssh/id_ed25519_localhost localhost
scp -i ~/.ssh/id_ed25519_localhost ~/hello-from-abdullah.txt localhost:~/
```

SSH login output:

```text
Welcome to Ubuntu 26.04.1 LTS
Last login: ...
```

The file was successfully copied to localhost using SCP.

Explanation:

SSH provides secure remote login. SCP securely transfers files. The private key must remain secret, while the public key can be shared and added to the remote user's authorized_keys file.

The localhost machine was used for testing because the partner's machine was unavailable.
# Part 6: Bash Scripts and Cron Jobs

### Task 1: System Report Script

Created `sys_report.sh` to display hostname, date, current username, and disk usage.

Script:

```bash
#!/bin/bash

host=$(hostname)
today=$(date +"%Y-%m-%d")
user=$(whoami)

echo "Hostname: $host"
echo "Date: $today"
echo "Current User: $user"
echo "Disk Usage:"
df -h /
```

Command:

```bash
chmod +x sys_report.sh
./sys_report.sh
```

Output:

```text
Hostname: ABDULLAH
Date: 2026-12-05
Current User: abdullah_rana
Disk Usage:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.7G  955G   1% /
```

### Task 2: Linux Backup Script

Created `backup_linux.sh` to compress the Linux assignment directory into a timestamped archive.

Script:

```bash
#!/bin/bash

src="$HOME/assignment/linux"
backup="$HOME/assignment/backups"

if [ ! -d "$src" ]; then
    echo "Error: Source folder does not exist"
    exit 1
fi

mkdir -p "$backup"
timestamp=$(date +"%Y-%m-%d-%H%M")

tar -czf "$backup/linux-$timestamp.tar.gz" -C "$HOME/assignment" linux

echo "Backup created successfully"
```

Commands:

```bash
chmod +x backup_linux.sh
./backup_linux.sh
ls -lh ~/assignment/backups/
tar -tzf ~/assignment/backups/linux-2026-12-05-0120.tar.gz
```

Output:

```text
Backup created successfully

linux/
linux/test.txt
linux/run.sh
linux/report.txt
linux/data/
linux/data/reports/
linux/data/archive/
linux/info.txt
linux/server.log
```

The backup script checks whether the source directory exists, creates the backup directory, and generates a compressed timestamped archive.

### Task 3: Website Status Check Script

Created `site_check.sh` to check whether the local website is responding with HTTP status 200.

Script:

```bash
#!/bin/bash

code=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$code" = "200" ]; then
    echo "OK"
else
    echo "FAIL: $code"
    exit 1
fi
```

Command:

```bash
chmod +x site_check.sh
./site_check.sh
```

Output:

```text
OK
```

When Apache was stopped, the script returned `FAIL: 000` and exit code 1.

### Task 4: Cron Job Every Two Minutes

Cron configuration:

```bash
*/2 * * * * /bin/bash /home/abdullah_rana/assignment/site_check.sh >> /home/abdullah_rana/assignment/cron.log 2>&1
```

Command to view cron jobs:

```bash
crontab -l
```

The job runs the website check every two minutes and appends its output to `cron.log`.

Log output:

```text
OK
OK
OK
OK
OK
OK
OK
OK
OK
OK
```

### Task 5: Additional Cron Expressions

Run a task every day at 2:30 PM:

```text
30 14 * * *
```

Run a task every weekday (Monday to Friday) at 6:00 AM:

```text
0 6 * * 1-5
```

### Explanation

Cron is a Linux scheduling service. It automatically executes commands at specified times. The five fields represent minute, hour, day of month
, month, and day of week.

# Part 4: Branching, Merge Conflicts and Pull Requests

### Task 1: Branching and Fast-Forward Merge

I created a branch named `add-notes` from main and made two commits on it. After switching back to main, I merged the branch and deleted it.

Commands used:

```bash
git switch -c add-notes
git add notes.md
git commit -m "Add DevOps notes"
git add notes.md
git commit -m "Expand DevOps notes"
git switch main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

The merge was a fast-forward merge because main had not received any new commits since the `add-notes` branch was created. Git simply moved the main branch pointer forward.

### Task 2: Merge Conflict

I created two branches, `branch-a` and `branch-b`. Both branches changed the same line in `greeting.txt`, which caused a merge conflict.

Conflict markers:

```text
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
```

I resolved the conflict by keeping both greetings:

```text
Hello from A
Hello from B
```

I then committed the resolved file.

```bash
git add greeting.txt
git commit -m "Resolve greeting merge conflict"
git log --oneline --graph
```

Explanation:

- `<<<<<<<` marks the beginning of the current branch's content.
- `=======` separates the two versions.
- `>>>>>>>` marks the end of the incoming branch's content.

Git could not resolve the conflict automatically because both branches changed the same line differently.

### Task 3: Pull Request

I created a branch named `add-abdullah-tip`, added three DevOps tips in `tips/abdullah.md`, committed the file and pushed the branch.

My Pull Request to my partner's repository:

https://github.com/Muhammadsiddiqui07/DevOps_Assignment-01/pull/2

Partner's Pull Request review: Pending. My partner needs to create a Pull Request before I can add two review comments, submit a review decision and merge it. I have not marked these steps as completed.

### Task 4: GitHub Issue

I created an issue in my own repository:

Title: Add Part 6 notes

Label: documentation

Issue link:

https://github.com/AbdullahRana18/devops-assignment-1/issues/1

I pushed a commit containing `Closes #1` in its commit message to automatically close the issue.
