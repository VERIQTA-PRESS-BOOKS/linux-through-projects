# Project 08 · Remote Linux Administration Toolkit

## 1. Prepare your lab

Use these files with Chapter 10. Use the isolated Ubuntu Server 24.04 LTS lab. Complete the chapter's trusted SSH setup and create the project inventory before deploying a file.

You’ll administer lab hosts from a workstation and verify that a file reaches the intended host. The SSH and inventory steps in Chapter 10 establish which lab machines the toolkit should contact.

## 2. Use the companion files

At **Phase 36, Build Generic File Deployment Script**, copy [deploy-file.sh](scripts/deploy-file.sh) to `~/remote-linux-admin-toolkit/scripts/deploy-file.sh` on the administration workstation. Run it as the lab administrator using the chapter's arguments. Use only the project hosts and the designated destination. Verify the copied file at the destination before moving on.

On the administration workstation, open `nano ~/remote-linux-admin-toolkit/scripts/deploy-file.sh` or use `vi` with the same path. Paste the complete script, save and run `bash -n ~/remote-linux-admin-toolkit/scripts/deploy-file.sh`. Apply the execute permission from Chapter 10. Before running its example, identify the source file on the workstation, the intended lab host in your inventory and the destination on that host.

When you use `nano`, press Ctrl+O, Enter and then Ctrl+X to save and exit. In `vi`, press `i` to enter insert mode before pasting. To save and exit, press Esc, type `:wq` and press Enter.

## 3. Verify your result

After the chapter’s deployment command, confirm the file exists at the exact path on the intended managed host. During the chapter’s reachability exercise, check the report for the unreachable host and verify the result on the intended destination.
