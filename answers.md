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
