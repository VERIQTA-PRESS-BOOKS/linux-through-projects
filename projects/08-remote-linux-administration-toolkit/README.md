# Project 08 · Remote Linux Administration Toolkit

## 1. Prepare your lab

Use these files with Chapter 10. Use the isolated Ubuntu Server 24.04 LTS lab. Complete the chapter's trusted SSH setup and create the project inventory before deploying a file.

You’ll administer lab hosts from a workstation and verify that a file reaches the intended host. The SSH and inventory steps in Chapter 10 establish which lab machines the toolkit should contact.

## 2. Use the companion files

At **Phase 36, Build Generic File Deployment Script**, copy [deploy-file.sh](scripts/deploy-file.sh) to `~/remote-linux-admin-toolkit/scripts/deploy-file.sh` on the administration workstation. Run it as the lab administrator using the chapter's arguments. Use only the project hosts and the designated destination. Verify the copied file at the destination before moving on.

On the administration workstation, open `nano ~/remote-linux-admin-toolkit/scripts/deploy-file.sh` or use `vi` with the same path. Paste the complete script, save and run `bash -n ~/remote-linux-admin-toolkit/scripts/deploy-file.sh`. Apply the execute permission from Chapter 10. Before running its example, identify the source file on the workstation, the intended lab hosts in your inventory and the destination on each host.

When you use `nano`, press Ctrl+O, Enter and then Ctrl+X to save and exit. In `vi`, press `i` to enter insert mode before pasting. To save and exit, press Esc, type `:wq` and press Enter.

## 3. Verify your result

### Before you deploy

Run Phase 37 from `admin01`. The deployment script takes two arguments, the local file and the remote directory. It reads the destination hosts from `config/hosts.conf`. Check that the inventory contains only the lab hosts you intend to change, and use the book’s SSH checks to confirm the aliases connect without an interactive prompt.

Create the destination directory on **both** managed servers as shown in Phase 37. Keep the quotes around `'~/project08-deploy'` in the deployment command so your local shell leaves the remote home path intact.

### Check the result on both servers

Run `echo $?` immediately after deployment. Use the per-host output to find any failed copy. Status `0` means every copy succeeded, `1` means at least one failed, and `2` indicates an argument, source file, or inventory problem. Follow the two verification commands in the book to read the file back on both servers.

During the unreachable-host exercise, use the chapter’s `remote-admin.sh check` command. That exercise checks whether the toolkit continues processing after an unavailable host. After recording the result, remove the temporary inventory entry before running another deployment.
