# PC REBIRTH - MONITORING 
## Introduction


## Goal
The goal of monitoring and process management in PC REBIRTH is to identify ressource usage, manage processes and services, and automate a system health report.

## Purpose 
Older computer has limited memory,storage and processing resources.
By monitoring, the user can identify potential problems.

## 1.System Information
### Objective 
Identify the computer ad see how long it has been running.

### Commands used 
```bash 
hostname
uptime
date
```

### Command explinations
| Command | Purpose |
|---|---|
| hostname | Displays the computer's name |
| uptime | Displays how long the computer has been running |
| date | Displays the date and time |

### Results 
-hostname: mx 
-uptime: 21:45:07
-date: Mon Nov 30 09:45:39 EST 2026

## 2.Memory monitoring 
### Objective 
Check how much RAM is used and how much is available

### Command used 
```bash 
free -h
```

### Command explanations
| Colomn | Meaning |
|---|---|
| total | Total memory |
| used | Used memomry |
| free | Unused memory |
| shared | Shared memory |
| buff/cache | Memory used for buffers and caching | 
| available | Estimated available memory |


The "h" is an option to see the values in human readble form.

## 3. Disk monitoring 
### Objective 
Check how much storage spac is left on the device.

### Command used 
```bash 
df -h
```

### Command explanation
| Colomn | Meaning |
|---|---|
| Filesystem | Storage device |
| Size | The capacity |
| Used | Used storage |
| Avail | Available storage |
| Use% | Amount of storage used in percentages |
| Mounted on | Location where the filesystem is attached |

## 4. Process monitoring 
### Objective 
View the processes running on the system 

### Command used 
```bash 
ps aux 
top
q (to exit top)
```
### Command explanation 
| Colomn | Meaning |
|---|---|
| User | Owner of the process |
| PID | Process ID |
| %CPU | Percentage of CPU used | 
| %MEM | Percentage of memory used | 
| STAT | Process state |
| COMMAND |  Command tha started the process |

`ps aux` shows a snapshot of all running processes at one momment while `top` updates it continiously.

## 5. Process Management 
### Objective 
Start, identify and terminate a process without restarting the computer.

### Commands used 
```bash 
sleep 300 & 
jobs -l 
ps -C sleep 
kill <PID> 
ps -p <PID>
```
### Explanation 
| Colomn | Meaning |
|---|---|
| sleep 300 &| Waits for 300 seconds and runs the process in the back|
| jobs -l  | List background jobs with PID |
|  ps -C sleep  | List running precesses names sleep | 
| kill <PID> | Kills the running process | 

## 6. Service Management 
### Objective 
Identify the service manager, checks, stop and start a system service.

### Command used 
```bash 
ps -p 1 -o comm=
systemctl status cups --no-pager
systemctl stop cups
systemclt start cups 
```

### Explanation 
| Colomn | Meaning |
|---|---|
| ps -p 1 -o comm=  --no-pager| Shows the init system and prints the output |
|systemctl status cups | Shows whether the CUPS service is running |
|systemctl stop cups | Stops the service |
|systemctl start cups | Starts the service |


## 7. Bash health check script

### Objective 
Automate the monitoring commands into a single scripts.

### Scripts: 'scripts/health_check.sh'
```bash
#!/bin/bash
#PC REBIRTH - System Monitoring
#Generates a system health report.
echo "======================================="
echo "PC REBIRTH HEALTH REPORT"
echo "======================================="
echo ""
echo "==== DATE AND TIME ===="
date
echo ""
echo "==== SYSTEM INFORMATION ===="
hostname 
uptime
echo ""
echo "==== MEMORY USAGE ===="
free -h
echo ""
echo "==== DISK USAGE ===="
df -h
echo ""
echo "==== RUNNING PROCESSES ===="
ps aux 
echo ""
echo "==== SERVICE STATUS ===="
systemctl status cups --no-pager
echo ""
echo "==== END OF HEALTH REPORT ===="
```

### Bash concepts
| Concept | Purpose |
|---|---|
| #!/bin/bash | Bash interpreter |
| echo | Displays section headings |

### Testing commands 
```bash
chmod +x scripts/health_check.sh		# give the script execution permission
./scripts/health_check.sh 				# runs the script
```

## 8. Report generation and testing

### Objective 
Save the output of the health_check script to a report file

### Commands 
```bash
./scripts/health_check.sh > ~/health_report.txt 2>&1
ls -lh ~/health_report.txt
less ~/health_report.txt
```

### Explanations
| Syntax | Purpose |
|---|---|
| > | Redirects output |
| 2>&1 | Redirects errors to the same file |
| ls -lh | List the files in human-readable units |
| less | Displays a file one page at a time |


## 9. Security integration 

### Objective 
Shows that the monitoring scripts works with the security configuration.

### Command used 
As root:
```bash 
install -o root -g technicians -m 750 scripts/health_check.sh /opt/Unix_Final_Project/scripts/
```

Then in the technicians account:
```bash 
su technicians 
/opt/Unix_Final_Project/scripts/health_check.sh 
/opt/Unix_Final_Project/scripts/health_check.sh > /opt/Unix_Final_Project/health_report.txt 2>&1
ls -l
```

### Explanations 
| Part | Purpose |
|---|---|
| install | Copies and sets the owner and permissions in one step |
| -o root -g technicians | Sets the owner to root and the group to techs. |
| -m 750 | owner can read, write and execute; groups can read and execute; others have no accesss |
