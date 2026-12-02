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

### 1.4 Cloning the GitHub Repository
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
### Prerequisites
- MX Linux installed
- Project repository cloned
- Root access

### 1. Switch to the Root Account

```bash
su
```
Verify that the current user is root:

```bash
whoami
```
### 2. Create User Accounts

Create the three accounts required for PC REBIRTH.

```bash
adduser administrator
adduser technician
adduser customer
```
Choose a secure password for each account.
The additional personal information fields can be left empty.

### 3. Create the Technicians Group
```bash
groupadd Technicians
```

### 4. Configure Group Memberships
Assign the technician to the Technicians group and
the administrator to the sudo group.

```bash
usermod -aG Technicians technician
usermod -aG sudo administrator
```
MX Linux may automatically assign new users to the
sudo group. If technician and customer belong to
this group, remove them:

```bash
gpasswd -d technician sudo
gpasswd -d customer sudo
```
Verify the group memberships:
```bash
id administrator
id technician
id customer
getent group Technicians
```
### 5. Verify Administrative Privileges

```bash
sudo -l -U administrator
sudo -l -U technician
sudo -l -U customer
```
The administrator should have full sudo authorization.
The technician and customer should not have full
administrative privileges.

MX Linux may grant limited default authorization
for screen brightness adjustment.
The security script verifies that the technician and customer cannot execute any of the three projects scripts using sudo. Other sudo authorization must be verified manually.

### 6. Create the Protected Directories

```bash
mkdir -p /opt/pc-rebirth/scripts/
mkdir -p /opt/pc-rebirth/reports/
```


### 7. Configure Directory Ownership


```bash
chown root:root /opt/pc-rebirth/
chown root:Technicians /opt/pc-rebirth/scripts/
chown root:Technicians /opt/pc-rebirth/reports/
```


### 8. Configure Directory Permissions


```bash
chmod 755 /opt/pc-rebirth/
chmod 750 /opt/pc-rebirth/scripts/
chmod 2770 /opt/pc-rebirth/reports/
```


| Directory | Permission | Purpose |
|---|---|---|
| pc-rebirth/ | 755 | Prevent unauthorized modifications |
| scripts/ | 750 | Allow technicians to access scripts without modifying them |
| reports/ | 2770 | Allow technicians to create reports and inherit the Technicians group |


Verify the directory configuration:


```bash
ls -ld /opt/pc-rebirth/
ls -ld /opt/pc-rebirth/scripts/
ls -ld /opt/pc-rebirth/reports/
```


### 9. Deploy the Security Script


Navigate to the cloned repository using its absolute
path. Replace PERSONAL_USER with the personal
account created during installation.


```bash
cd /home/PERSONAL_USER/Unix_Final_Project
```


Verify the script syntax:


```bash
bash -n scripts/security.sh
```


Copy the security script into the protected directory:


```bash
cp scripts/security.sh /opt/pc-rebirth/scripts/
```


Configure ownership and permissions:


```bash
chown root:root /opt/pc-rebirth/scripts/security.sh
chmod 700 /opt/pc-rebirth/scripts/security.sh
```


### 10. Verify Technician Access


Switch to the technician account:


```bash
su - technician
```


Verify access to the protected directories:


```bash
ls -l /opt/pc-rebirth/scripts/
touch /opt/pc-rebirth/reports/test.txt
ls -l /opt/pc-rebirth/reports/
```


Remove the temporary test file:


```bash
rm /opt/pc-rebirth/reports/test.txt
```


Return to root:


```bash
exit
```


### 11. Verify Customer Restrictions


Switch to the customer account:


```bash
su - customer
```


Attempt to access the protected directories:


```bash
ls /opt/pc-rebirth/scripts/
ls /opt/pc-rebirth/reports/
```


Both commands should return Permission denied.


Return to root:


```bash
exit
```


### 12. Final Security Verification


Complete the Health and Monitor Script Setup and
Maintenance Script Setup sections before performing
the final security verification.


Once all three scripts have been deployed, execute
the security verification script as root:


```bash
/opt/pc-rebirth/scripts/security.sh
```


The script verifies user accounts, group memberships,
administrative privileges, directory ownership,
directory permissions and deployed script permissions.


The expected final result is:


ALL SECURITY CHECKS PASSED
Return to the your personal user account before continuing to the monitoring setup.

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

### 5. Deploy the Health Check Script

Navigate to the project repository and switch to root.
```bash
cd ~/Unix_Final_Project
su
```
Verify the script syntax and copy it into the protected directory.
```bash
bash -n scripts/health_check.sh
cp scripts/health_check.sh /opt/pc-rebirth/scripts/
```
Configure ownership and permissions.
```bash
chown root:Technicians /opt/pc-rebirth/scripts/health_check.sh
chmod 750 /opt/pc-rebirth/scripts/health_check.sh
```
These permissions allow the technician to execute the
monitoring script without modifying it.

### 6. Generate a health report
Switch to the technician account:
```bash
su - technician
```
Execute the health check script and save  the report in the protected reports directory:
```bash
/opt/pc-rebirth/scripts/health_check.sh /opt/pc-rebirth/reports/health_report.txt
```
Verify that the report exists and view its contents:
```bash
ls -lh /opt/pc-rebirth/reports/health_report.txt
less /opt/pc-rebirth/reports/health_report.txt
```

Return to personal account.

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
### 2. Prepare the Maintenance Script
Make the script executable and verify its syntax.

```bash
chmod +x scripts/maintenance.sh
bash -n scripts/maintenance.sh
```
### 3. Deploy the Maintenance Script
Copy the maintenance script into the protected scripts directory.
```bash
sudo cp scripts/maintenance.sh /opt/pc-rebirth/scripts/
```

Configure ownership and permissions.
```bash
sudo chown root:root /opt/pc-rebirth/scripts/maintenance.sh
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

## Final System Verification
Once all three scripts have been deployed, switch to the root and verify the complete system configuration.
```bash
ls -l /opt/pc-rebirth/scripts/
/opt/pc-rebirth/scripts/security.sh
exit
```
Expected result
**ALL SECURITY CHECKS PASSED**
