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
