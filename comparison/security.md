# PC-REBIRTH - Security Technical Comparisons

## 1. Storing PC-REBIRTH Project Files and Scripts

Linux uses a hierachical filesystem structure to organize files, applications and system resources. 
The ```/opt``` and ```/usr``` are two folders in this structure. Both can contain application-related files, but they have different purposes.

### /opt

Advantages:

- Provides a dedicated location for additional software packages.
- Allows applications to maintain their own directory structures.
- Keeps project files separate from standard operating system files.
- Makes application ownership and permissions easier to manage.
- Reduces the possibility of conflicts with distribution-managed files.

Disadvantages:

- Requires administrators to create and configure application directories.
- Applications are not automatically included in the system's executable search path.
- Additional configuration may be necessary to manage application access.

### /usr

Advantages:

- Provides a standardized location for system applications and resources.
- Contains commonly used commands, libraries and shared resources.
- Integrates with the operating system's package management system.
- Follows an established filesystem organization.

Disadvantages:

- Is primarily intended for system-managed software and resources.
- Placing a large custom project directory directly under /usr does not follow the Filesystem Hierarchy Standard.
- Modifying system-managed files can create conflicts with operating system updates.
- Provides less separation between custom project files and the standard system hierarchy.

### Selected Option: /opt

For PC REBIRTH, we selected /opt as the location for our project directory. We felt it was the most sutable for our project because it's specifically made to hold additional application software packages. The folder is also managed application/provider, and makes it easier to isolate individual applications, instead of having their components scattered across multiple folders.


## 2. Giving Administrative Privileges

Linux provides different methods of obtaining administrative privileges. Two commonly used commands are ```su``` (Substitute User) and ```sudo``` (Superuser Do).

Both commands allow users to perform operations under another user's identity, including the root account. However, they differ in how privileges are granted, how authentication works and how administrative access is controlled.

### su (Substitute User)

Advantages:

- Allows users to switch between different accounts.
- Provides access to another user's working environment.
- Useful for testing account permissions and configurations.
- Allows administrators to perform multiple operations within one session.

Disadvantages:

- Requires knowledge of the target account's password.
- Switching to root provides an extended privileged session.
- Accidentally executing commands as root can damage the operating system.
- It is easier to lose track of the current user identity.

### sudo (Superuser Do)

Advantages:

- Allows authorized users to execute administrative commands without sharing the root password.
- Privileges can be granted to specific users and restricted commands.
- Provides better accountability through command logging.
- Reduces the need to remain logged in as root.
- Supports the principle of least privilege.

Disadvantages:

- Requires additional configuration and user authorization.
- Incorrect sudoers configuration can grant excessive privileges.
- Users must authenticate before performing authorized operations, depending on the configuration.
- A user with unrestricted sudo access can still perform potentially destructive administrative operations.

### Selected Solution: sudo

For PC REBIRTH, we selected sudo as the administrative privilege management method. When we add the administrator user to the sudo group, it allows it to perform system administration tasks when necessary. By excluding the customer and technician users,  it can prevent unauthorized administrative access.

Overall, this approach provides better control over administrative privileges and reduces the risks associated with maintaining permanent root sessions. It also supports the principle of least privilege, ensuring that each user receives only the permissions necessary for their responsibilities.
