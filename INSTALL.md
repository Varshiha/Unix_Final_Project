These are the steps to install MX Linux.
## 1. Basic System Setup
### 1.1 Downloading MX Linux

1. Visit the official MX Linux download page:
   https://mxlinux.org/download-links/

2. Locate the MX-25.3 release.

3. Under the Xfce desktop option, select
   `MX-25.3_Xfce_x64`.

4. Download the ISO file and save it on the host computer.

**Selected distribution:** MX Linux 25.3 Xfce (64-bit)

**Direct download:**
[MX-25.3_Xfce_x64.iso](https://sourceforge.net/projects/mx-linux/files/Final/Xfce/MX-25.3_Xfce_x64.iso/download)

### 1.2 Creating the Virtual Machine

1. Open VMware Workstation.
2. Select "Create a New Virtual Machine".
3. Select the downloaded MX Linux ISO file.
4. Select Linux as the guest operating system.
5. Select Debian 12.x 64-bit as the version.
6. Enter a name for the virtual machine.
7. Allocate 20 GB of virtual disk space.
8. Finish creating the virtual machine.

### 1.3 Installing MX Linux

1. Power on the virtual machine.
2. Boot into the MX Linux live environment.
3. Click the installer icon on the desktop.
4. Configure the keyboard settings or leave the default one.
5. Select the option to install MX Linux using the entire virtual disk.
6. Confirm the formatting of the virtual disk.
7. Configure a swap file of 1024 MB.
8. Leave hibernation and zram disabled.
9. Set the computer name (hostname) to `mx`.
10. Configure the language and time zone.
11. Create a personal user account and choose a secure password.
12. Enable the root administrator account and choose a secure root password.
13. Complete the installation.
14. Restart the virtual machine.
15. Log in using the personal user account.

### 1.4 Verifying the Installation
Open the terminal and execute the following commands.

### 1.5 Cloning the GitHub Repository
**Verify that Git is installed:**
```bash
git --version
```
If Git is not installed, switch to the root account
and install it:
```bash
su
apt update
apt install git
exit
```
**Navigate to the home directory:**
```bash
cd ~
```
**Clone the project repository:**
```bash
git clone https://github.com/Varshiha/Unix_Final_Project.git
```
If the repository is private, authorized GitHub access
and HTTPS authentication are required.

**Navigate to the project directory:**
```bash
cd Unix_Final_Project
```
**Verify the repository contents:**
```bash
ls
```
The repository contains the Bash scripts, technical comparisons, documentation and screenshots required for the PC REBIRTH project.

The system is now ready for user account creation,
security configuration and script deployment.
## User and Security Script Setup
REND
## Health and Monitor Script  Setup 

### 1. Required monitoring commands and dependencies 

```bash
hostname 
uptime
date 
free
df 
ps
top 
systemctl
```


| Command | Package | Purpose |
|---|---|---|
| hostname | hostname | Display's the computer's name |
| date , df | coreutils | Date/time and disk usage |
| uptime , free , ps , top | procps | Uptime, memory and process monitoring |
| systemctl | systemd | Service management (only if the system uses systemd) |
| cups (service) | cups | Printing service used for the device management demo|

If CUPS is missing, install it as root: 

```bash
apt install cups
```

### 2. Identify th service manager

```bash
ps -p 1 -o com=
```

-If the output is 'systemd' then use the 'systemctl' commands in section 4.
-If it shows another init system like 'init' then use the 'service' commands in section 4. 


### 3. Manage a test process 

```bash 
sleep 300 &		# start a harmless background process
jobs -l			# list it and show its process ID (PID)
ps -C sleep		# confirm it's running
kill <PID>		# replace <PID> with the real process PID
ps -p <PID>		# confirm it no longer appears
```

Only terminate the test process you created.

### 4. Manage the selected service (CUPS)

Switch to root:

```bash
su
```
With systemd:

```bash
systemd status cups --no-pager	# check status
systemd stop cups				# stop (inactice)
systemd start cups				# start (active)
```

With another system:

```bash 
service cups status 
service cups stop
sevice cups start 
```

Return to regular account:

```bash
exit
```

### 5. execute the health_check script

From the repository directory:

```bash
chmod +x scripts/health_check.sh		# give execution permission
bash -n scripts/health_check .sh 		# check syntax
./scripts/health_check.sh 				# run the script
```

### 6. Generate a health report

```bash 
./scripts/health_check.sh > ~/health_report.txt 2>&1
ls -lh ~/health_report.txt 		# comfirm the file exists
less ~/health_report.txt 		# read it (q to exit)
```

## Maintenance Script Setup
### Prerequisites
- MX Linux installed
- Project repository cloned
- Internet connection
- Administrative privileges
- Security directories and permsissions configured

### 1.Navigate to the Project Repository

```bash
cd ~/Unix_Final_Project
```
### 2. Prepare the Mantenance Script
Make the script executable and verify its syntax.

```bash
chmod +x scripts/maitenance.sh
bash -n scripts/maintenance.sh
```
### 3. Deploy the Maintenance Script
Copy the maintenance script into the protected scripts directory.
```bash
sudo cp scripts/maintenance.sh /opt/pc-rebirth/scripts/
```

Configure ownership and permissions.
```bash
sudo chown root:root /opt/pc-rebirth/scripts/
sudo chmod 700 /opt/pc-rebirth/scripts/maintenance.sh
```

### 4. Execute the Maintenance Script
As the authorized administrator, execute:
```bash
sudo /opt/pc-rebirth/scripts/maintenance.sh
```
### 5. Maintenance Menu
Select the desired maintenance operation.
1. Check disk space
2. Clean package cache
3. Check available software updates
4. Upgrade all packages
5. Upgrade a selected packaga
6. Exit

Review available storage and package requirements before proceeding with upgrades/

### 6. Verify the Setup
- Verify that the maintenance appears
- Select option 1 to display disk usage
- Select option 6 to exit the menu
- Verify that the execution without administrative privileges is denied.

### 7. Additional Documents
In the folder documentation in the project, we have maintenance.md and maintenance_script.md to undertstand the script in more details.
As well as a screenshots folder to see outputs. 
