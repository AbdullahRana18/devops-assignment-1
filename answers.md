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
