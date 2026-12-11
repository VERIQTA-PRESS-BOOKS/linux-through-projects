# Project 04 · Linux Storage Management Environment

Keep Chapter 6 of *Linux Through Projects* open. Use this page to copy the two scripts and check the device, mount, and account details that matter when you run them. Work in the disposable Ubuntu 24.04 storage guest from the book.

## Copy a script into your lab

1. Select the download for your current book step in the table below. On the file page, select **Raw** and copy from `#!/usr/bin/env bash` through the last line.
2. In your Ubuntu guest terminal, run `cd ~/linux-storage-management`. Use the path from the table. The examples below use the health script.

### If you use nano

1. Run `nano scripts/storage-health.sh`.
2. Paste one complete copy of the script.
3. Press **Ctrl+O**, then **Enter** to save. Press **Ctrl+X** to return to the shell.

### If you use vi

1. Run `vi scripts/storage-health.sh`.
2. Press **i**, then paste one complete copy of the script.
3. Press **Esc**, type **:wq**, and press **Enter** to save and return to the shell.

### Check and run the saved file

1. Run `bash -n scripts/storage-health.sh` with the path of the script you saved. If Bash reports an error, check the copied file before proceeding.
2. Run `chmod u+x scripts/storage-health.sh`, substituting the validator’s path if that is the file you saved.
3. Run the script at its matching step using the account and command in the table.

## Find the file for your current step

| Book step | Download | Save as | Run from the workspace |
| --- | --- | --- | --- |
| Phase 21 · Build a Storage Health Script | [Storage health report](scripts/storage-health.sh) | `scripts/storage-health.sh` | `sudo ./scripts/storage-health.sh` |
| Automated Validation Script | [Storage validator](tests/storage-validation.sh) | `tests/storage-validation.sh` | Run `sudo -v`, then `./tests/storage-validation.sh` as your ordinary lab user. |

## Check these handoffs as you work

- **Disk names and UUIDs:** Use the book’s inventory to match each disposable disk to your VM before partitioning or formatting. Device names can differ from the examples. In `/etc/fstab`, replace the UUID placeholder with the actual filesystem UUID from your lab. Follow the book’s verification and mount checks before rebooting.
- **Mounts and permissions:** Confirm all four expected filesystems are mounted at their intended paths. A directory can exist even when its filesystem is missing. If you just changed your group membership, use a fresh login and confirm the group is active before running the validator. It needs to test file creation as your ordinary account.
- **Reboot and recovery:** Compare the mount sources and targets before and after reboot as shown in the book. Repeat the appropriate checks after recovering the archive mount.
- **Cleanup:** Copy your portfolio evidence off the lab disks first. Use the book’s inventory to identify the four project mount entries and disposable devices before removing anything.

## Diagnose a mount or permission check

- **Before reboot:** Confirm each intended mount point shows its own filesystem. A disk-usage command on an unmounted directory can report the filesystem that contains the directory, such as root. Compare the mount source and target with the chapter’s before-reboot evidence.
- **Automated validation:** If a mount check passes but file creation fails, confirm that you ran the validator as the intended lab user. Use a fresh login after a group change, then check the user’s active groups and the mounted directory’s permissions before rerunning.

### §10 · Map each example disk to your own lab

Before partitioning, write down the device for application data, the archive, and the LVM exercise. Use the virtual disk inventory and the guest’s listed size and identity to make the mapping. For an NVMe disk, the first partition has a name such as `/dev/nvme1n1p1`. If you cannot distinguish two same-size disks, identify them in the hypervisor before continuing. Recheck the mapping after any reboot and before cleanup. Leave the disk backing `/` and any device with an unexplained signature alone.
