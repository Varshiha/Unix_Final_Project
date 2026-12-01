These are the steps to install MX Linux.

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
