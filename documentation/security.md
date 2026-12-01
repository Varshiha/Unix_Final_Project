# PC-REBIRTH - User Management and System Security

## Introduction

### Goal
The goal of User Management and System Security in PC-REBIRTH is to create a secure environment for the refurbished computers using MX Linux.

### Proposed Solution
The system has three users: Administrator, the Technician, and the Customer, who each have their own responsabilities.
Using a security-check bash file and a report files, the authorized users will be able to determine whether their has been a breach of security.

## 1.Project Repository Setup
### Objective
Add security files to previously made repository folders (Documentation, Comparison, and Scripts

### Commands Used

```bash
touch scripts/security.sh
touch comparison/security.md
touch documentation/security.md
```
- touch: creates a file

### Result
The security files were successfully created

## 2. User Management Accounts

### Creating User Accounts
Three accounts were made.

|Account|Purpose|
|---|---|
|Administrator | Performs system administration|
|Technician | Accesses maintenance resources|
|Customer | Uses the computer for daily activities|
The adduser and passwd commands were used to initialize the users

### The Technicians Group
The Technicians group was created to simplify permission management.
Instead of assigning permissions individually to every technician, they could be assigned simultaneously to all users of the group.

### Assigning Groups
The technician user was assigned to the Technicians group.
It allows the user to have access to shared maintenance resources, while keeping other users restricted.

The administrator user was assigned to the sudo group.
This allows the user to execute authorized commands with elevated privileges without having to be logged in as root.
Only the administrator was granted sudo privileges, and the customer was left with its default group.

## 3.Directory Creation and Configuration

### Creating Project Directories
Two directories were created inside /opt/pc-rebirth/:
- scripts/: stores bash scripts used for system maintenance, monitoring, and security verification.
- reports/: stores generated system health and maintenance reports.
The mkdir -p command was used to make the directories.
```bash
mkdir -p /opt/pc-rebirth/scripts/
mkdir -p /opt/pc-rebirth/reports/
```

### Configuring Directory Ownership
The chown command was used to assign ownership:
```bash
chown administrator:administrator /opt/pc-rebirth/
chown administrator:Technicians /opt/pc-rebirth/scripts/
chown administrator:Technicians /opt/pc-rebirth/reports/
```
The administrator was given full ownership of the main project directory, while the Technicians group owns the scripts and reports subdirectories, allowing it to have access to shared maintenance resources without giving it ownership of the main project directory.

### Configuring Directory Permissions
The chmod command was used to assign directory permissions
```bash
chmod 755 /opt/pc-rebirth/
chmod 750 /opt/pc-rebirth/scripts/
chmod 2770 /opt/pc-rebirth/reports/
```
The main project directory was given a 755 permission, which allows users to access it while preventing unauthorized modifications.
The scripts/ subdirectory was given a 750 permission, which allows technicians to read and access scripts without modifying them, and prevents other users from accessing them.
The reports/ subdirectoryy was given a 2770 permission, which allows administrators and technicians to access and modify the files, but denies other users access.
- The 2 inn 2770 enables the setgid permission, which causes files and directories to inherit their parent directory's group, which is Technicians. This ensures that reports created by technicians remain associated with their shared Technicians group.


## 4. Creating Security.sh 
The bash script Security.sh is used to automate the verification of user accounts, group memberships, administrative privileges, directory ownership and permissions on the PC-REBIRTH system.

The script reduces the need for manual security check by automatically comparing the current system configuration with the expected security settings.

It also helps identify configuration errors and make sure that each user has only the necessary permissions to perform their tasks.

The script is located in under the projects scripts/ directory, and will be deployed to ```/opt/pc-rebirth/scripts/security.sh``` after testing and approval.

### Bash Security Verification Script
Security.sh uses a "check()" function to print a "PASS" or a "FAIL" verification message, based on two variables, the first one being the statement to validate, and the second being the validation, true or false. The output will be "PASS" if the second variable is true, and "FAIL" if it isn't. The function also uses a counter called "FAILURES", which is initialized to 0 at the beginning of the script, and increments whenever an operation fails. The check function is useful because we don't need to write if-else code blocks everytime we want to determine the output, we can just call it.

The check function is used to determine if the three previously mentioned user accounts exist. 
For each one, the bash retrieves the user's exit status throught the command "id user &>/dev/null" (here, user could be replaced with administrator, technician, or customer). Then, the script uses the check function to find out if the exit status is 0 (which means it's sucessful, so the user exists). The script echoes true or false based on the success of the command. 
For example, if the statement is "Administrator exists", and the command returns 0, it would echo true, and the output message would be "PASS: Administrator exist".

A similar concept is used to verify group membership. 
For example, the script verifies the exisitence of the Technicians group. This time, the command uses "getent", which gets entries from the system's databases. Like with the previous test, the next command (check "Technician group exists." "$([ $? -eq 0 ] && echo true || echo false)") checks if the first command (getent group Technicians &>/dev/null) outputs an exit status 0. If so, it will echo true, and the test will show "PASS".

The administrative privilege verification part of the script checks for sudo authorization for all three accounts. 
It uses ```sudo -l -U username``` to check the sudo authorization of the users. The difference is that for administrator, the script doesn't look for any error output, meanwhile it specifically looks for the words 'not allowed' for the technician and customer accounts. Following the previously mentioned command, it redirects its error output to /dev/null, and then pipes it to ```grep -q 'not allowed'```. This is to verify that only the administrator user has sudo authorization.

The directory permissions verification checks the ownership and permissions of the ```/opt/pc-rebirth/scripts``` and the ```/opt/pc-rebirth/reports``` subdirectories.
To verify the ownership, it uses the command ```"$(stat -c '%U:%G' directoryPath)" = "root:Technicians"``` inside an if-else code block. A similar command is used to verify the directory permissions: ```` "$(stat -c '%a' directoryPath)" = "permission in numeric form" ```.
- %U displays the file or directory owner
- %G displays the group owner
- %a displays the file or directory permission in numeric form

The deployed script permission verification uses the same process as the previous test to verify the permissions of the deployed bash scripts 'maintenance.sh', 'health_check.sh' and 'security.sh'.
It uses the command ``` "$(stat -c '%a' directoryPath)" = "permission in numeric form" ``` inside an if-else code block.

### Commands Used
|Command|Purpose|
|---|---|
|id | Retrieves user identity and group membership information|
|getent group | Checks whether groups exist|
|sudo -l -U | Checks a user's sudo authorization|
|stat | Retrieves directory ownership and permission information|
|grep | Searches for specific information in command output|
|if | Evaluates conditions and determines whether a check passes or fails|

### Script Testing and Failure Detection
The script was tested by changing the permissions on the ```/opt/pc-rebirth/reports``` subdirectory from 2770 to 2750. If, when the script was executed, the reports folder validation showed "FAIL", then the test was successful. Per precaution, I saved the successful script output to a file called ```security_success.txt``` before changing the permissions in root.

### Challenges and Solutions
One of the biggest challenges faced while creating the security bash script was debugging. Many of the verification code lines were very long, which made small mistakes like forgetting a space, or adding an extra bracket take much longer to find.
To fix this, I simplified many of the long verification code into if-else code blocks, which improved readability and understanding, and made it easier to spot syntax errors.
