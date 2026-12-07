# Project 05 · Production-Style Linux Web Server

## 1. Prepare your lab

Use these files with Chapter 7. Prepare the Ubuntu 24.04 Nginx server and independent lab client. Configure the site, permissions, and firewall using the chapter before running these checks.

Nginx can be running and still serve the wrong page. Check the service, the HTTP response, and the expected content. Test from the separate lab client to verify that the firewall allows the intended path.

## 2. Use the companion files

| Book step | Download | Lab destination |
| --- | --- | --- |
| PHASE 13: Build the Web Health Script | [web-health.sh](scripts/web-health.sh) | `~/production-web-server/scripts/web-health.sh` |
| Automated Final Validation | [web-validation.sh](tests/web-validation.sh) | `~/production-web-server/tests/web-validation.sh` |

### Copy and prepare the file

1. On the guest named in the chapter, open a terminal and run **hostname** and **whoami**. Enter the workspace you created in the chapter:

   ~~~bash
   cd ~/production-web-server
   pwd
   ~~~

2. Open the download from the table and select **Raw**. Copy the script starting with **#!/usr/bin/env bash**. Open the destination in your terminal with **nano scripts/web-health.sh** or **vi scripts/web-health.sh**. Use the matching destination from the table for the other files.
3. In **nano**, paste, press **Ctrl+O**, **Enter**, then **Ctrl+X**. In **vi**, press **i**, paste, then press **Esc**, type **:wq**, and press **Enter**. If replacing an earlier version, replace its contents with one complete copy.
4. Back at the shell, check syntax and make the file executable. Repeat with the correct path for each script.

   ~~~bash
   bash -n scripts/web-health.sh
   chmod u+x scripts/web-health.sh
   ~~~

   If Bash prints a syntax error, fix the saved file before continuing. Use the commands below to run the script at the right point in the chapter.

### Run the web checks from the correct host

1. At Phase 13, run **sudo ./scripts/web-health.sh** on the web server after the syntax and permissions checks. Confirm that Nginx is serving the expected project page.
2. At the automated final validation step, save **tests/web-validation.sh**, check its syntax, and make it executable. Run **./tests/web-validation.sh** on the server as the lab administrator. Some checks may prompt for sudo.
3. Use the book’s separate client commands to verify HTTP and the expected page from the other machine. Repeat after the firewall exercise and after reboot. Keep SSH available as directed in the chapter.

## 3. Verify your result

Copy the listing at the step shown and use the chapter’s account, permissions and run command. Record the observed results before proceeding.

Verify HTTP from the separate client. After the firewall exercise, confirm that SSH and HTTP behave as expected, then restore the original firewall and site state during cleanup.
