# Project 01 · Linux User & Access Management System

Use these files with Chapter 3. Use the isolated Ubuntu Server 24.04 LTS administration guest prepared in Section 3.5. Work as the named lab administrator and keep console access and a recovery point available.

Build the groups, users, and directories in the chapter before running the checks below. Place the downloaded files under `~/linux-user-access-management` at the relative paths shown.

| Book step | Download and relative lab path | What to verify |
| --- | --- | --- |
| 3.13 Automating User Provisioning and Deprovisioning | [scripts/provision-lab-user.sh](scripts/provision-lab-user.sh) | The lab account has the intended group and home directory, its password stays locked, and a duplicate run is refused. |
| 3.15 Testing Authorized and Unauthorized Operations | [tests/test-access.sh](tests/test-access.sh) | The intended accounts can perform allowed operations, and the test confirms the expected denials. |

For Section 3.14, follow the book to create the access-audit script. Finish the chapter’s cleanup after recording your results.

Run the checks as directed in Chapter 3. Compare what each lab user can access with the chapter’s access matrix.
