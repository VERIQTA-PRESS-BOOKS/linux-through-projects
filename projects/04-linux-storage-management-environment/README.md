# Project 04 · Linux Storage Management Environment

## 1. Prepare your lab

Use these files with Chapter 6. Use the disposable Ubuntu 24.04 storage guest. Verify device identities and complete the four mounts in the chapter before using these checks. Take the recovery point the chapter specifies.

The health report shows the devices and mounted filesystems Linux sees. The validation script checks that each intended mount is active and that the ordinary lab account has the expected access.

## 2. Use the companion files

| Book step | Download | Lab destination |
| --- | --- | --- |
| PHASE 21: Build a Storage Health Script | [storage-health.sh](scripts/storage-health.sh) | `~/linux-storage-management/scripts/storage-health.sh` |
| Automated Validation Script | [storage-validation.sh](tests/storage-validation.sh) | `~/linux-storage-management/tests/storage-validation.sh` |

### Copy and prepare the file

1. On the guest named in the chapter, open a terminal and run **hostname** and **whoami**. Enter the workspace you created in the chapter:

   ~~~bash
   cd ~/linux-storage-management
   pwd
   ~~~

2. Open the download from the table and select **Raw**. Copy the script starting with **#!/usr/bin/env bash**. Open the destination in your terminal with **nano scripts/storage-health.sh** or **vi scripts/storage-health.sh**. Use the matching destination from the table for the other files.
3. In **nano**, paste, press **Ctrl+O**, **Enter**, then **Ctrl+X**. In **vi**, press **i**, paste, then press **Esc**, type **:wq**, and press **Enter**. If replacing an earlier version, replace its contents with one complete copy.
4. Back at the shell, check syntax and make the file executable. Repeat with the correct path for each script.

   ~~~bash
   bash -n scripts/storage-health.sh
   chmod u+x scripts/storage-health.sh
   ~~~

   If Bash prints a syntax error, fix the saved file before continuing. Use the commands below to run the script at the right point in the chapter.

### Run the health report and validator on the storage guest

1. At Phase 21, run **sudo ./scripts/storage-health.sh** after the syntax and permissions checks. Use the report to check device names, disk space, and inode availability. Compare with your notes from setup.
2. At the automated validation step, save **tests/storage-validation.sh**, check its syntax, and make it executable. Confirm your lab group membership is active, then run **sudo -v** followed by **./tests/storage-validation.sh** as your ordinary lab user. The script uses sudo where needed and checks file creation as your user.
3. If a check reports a missing mount, confirm both the device and its mount point using the book before creating test files. An existing directory does not establish that a filesystem is mounted there.

## 3. Verify your result

Copy the listing at the step shown and use the chapter’s account, permissions and run command. Record the observed results before proceeding.

Confirm that all four lab mounts are present. Repeat the validation after reboot and after restoring the archive mount in the recovery exercise.
