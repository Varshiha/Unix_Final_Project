# PC-REBIRTH - Maintenance and Automation

## Introduction

### Goal
The goal of the maintenance script is to simplify system maintenance on refurbished computers running MX Linux.

### Proposed Solution
An interactive Bash script was created to allow administrators to monitor disk space, clean the package cache and manage software updates without executing each command individually.

The commands were initially tested manually and are documented in maintenance.md

## 1. Administrative Privilege Verification

The script uses `id -u` to retrieve the current user's ID. If the ID is not 0, access is denied and the script terminates.

```bash
USER_ID=$(id -u)


if [ "$USER_ID" -ne 0 ]; then
    echo "Access denied: Root privileges are required."
    exit 1
fi
```

## 2. Maintenance Functions
Each maintenance operation was placed in a seperate function to improve code organization, readability, and reusability. This allows individual operations to be tested and maintained independently.

### Disk Space Monitoring
The `check_disk_space()` function displays the storage usage of the root filesystem using `df -h /`.
This function is also reused before package upgrades.

### Package Cache Cleanup
The `clean_cache()` function displays the cache size before cleanup and asks the administrator for confirmation.
Conditional statements handle three possible inputs:
- y: Perform cleanup and display the updated cache size.
- n: Cancel the cleanup.
- Any other input: Display an error message.

**Commands used:**
- `du -sh /var/cache/apt/archives` : Displays the cache size
- `apt clean` : Removes cached package files.

### Software Update Verification
The `check_updates()` function refreshes package information and provides two display options:
- Detailed package information.
- Package names only.

**Commands used:**
- `apt update` : Refreshes package information
- `apt list --upgradable` : Lists available package upgrades 

The second option uses `awk` to extract package names from the command output.
```bash
apt list --upgradable 2>/dev/null | awk -F'/' 'NR>1 {print $1}'
```

### Upgrade All Packages
The `upgrade_all_packages()` function displays available disk space, refreshes package information using `apt update` and executes `apt upgrade`
An if-else statement checks whether the upgrade operation was successful.

```bash
if apt upgrade; then
    echo "Upgrade completed successfully."
else
    echo "Upgrade failed or was cancelled."
fi
```
During testing, the upgrade was cancelled after reviewing the storage requirements

### Upgrade a Selected Package
The `upgrade_selected_package()` function allows the administrator to select a specific package to upgrade.
Available package names are retrieved and stored in a variable.
```bash
PACKAGES=$(apt list --upgradable | awk -F '/' 'NR>1 {print $1}')

The `grep -Fxq` command verifies that the entered package name exactly matches a package in the list.

```bash
echo "$PACKAGES" | grep -Fxq -- "$PACKAGE_NAME"
```
If the package name is valid, the script initiates the upgrade using:
```bash
apt install --only-upgrade "$PACKAGE_NAME"
```
Otherwise, an error message is displayed.

## 3. Interactive Maintenance Menu
A while loop repeatedly displays the maintenance menu, while a case statement calls the corresponding function based on the administrator's selection.
The script pauses after each operation to allow the administrator to review the results.

Option 6 terminates the script.

## 4. Challenges and Solutions

### Administrative Privileges
Some maintenance commands could not be executed as a regular user. A user ID verification was added to restrict script execution to root privileges.

### Package List Readability
The detailed list of available updates was difficult to navigate. The awk command was used to provide a simplified list containing only package names.

### Debugging
During development, syntax errors occurred in conditional statements, including missing spaces and closing fi statements. The script was tested progressively as each function was implemented.

 
