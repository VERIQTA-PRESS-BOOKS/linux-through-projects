# Project 05 · Production-Style Linux Web Server

Keep Chapter 7 of *Linux Through Projects* open. Use this page to copy each script at its book step. Keep two terminals available so you can tell what works on the Nginx server and what the separate lab client can reach.

## Copy a script into your lab

1. Select the script for your chapter step in the table below. On the file page, select **Raw** and copy from `#!/usr/bin/env bash` through the last line.
2. In your Ubuntu web server terminal, run `cd ~/production-web-server`. Use the file path from the table. The examples below use the health script.

### If you use nano

1. Run `nano scripts/web-health.sh`.
2. Paste one complete copy of the script.
3. Press **Ctrl+O**, then **Enter** to save. Press **Ctrl+X** to exit.

### If you use vi

1. Run `vi scripts/web-health.sh`.
2. Press **i**, then paste one complete copy of the script.
3. Press **Esc**, type **:wq**, and press **Enter** to save and exit.

### Check and run the saved file

1. Run `bash -n scripts/web-health.sh` or `bash -n tests/web-validation.sh`, depending on which file you saved. If Bash reports an error, check what you copied.
2. Run `chmod u+x` followed by that same file path.
3. Use the command in the table at the matching step. The final validator runs as your named administrator and may prompt for sudo.

## Find the file for your current step

| Book step | Download | Save as | Run from the workspace |
| --- | --- | --- | --- |
| Phase 13 · Build the Web Health Script | [Web health script](scripts/web-health.sh) | `scripts/web-health.sh` | `sudo ./scripts/web-health.sh` |
| Automated Final Validation | [Web validator](tests/web-validation.sh) | `tests/web-validation.sh` | `./tests/web-validation.sh` |

## Check these handoffs as you work

- **Phase 9 · Check which site answered.** HTTP 200 confirms that a page was served. Look for the VERIQTA page text too. If the packaged default page persists after a successful reload, inspect the enabled site links. Use the book’s check for the default link before removing it, and keep the recorded target for cleanup.
- **Phases 11–12 · Use each terminal for its own check.** On the Nginx server, `127.0.0.1` checks the local listener. On the independent client, replace the book’s example IP with the address of your server reachable from that client. If the local check works but the client cannot connect, check the address and network path, then compare the guest listener and UFW rules. Keep your console and existing SSH session open until a second SSH login succeeds.
- **Reboot and final validation · Check status and content.** After reboot, reconnect and check that the service came up on its own before starting it manually. Check the page content as well as the status. The script’s checks run on the server. Repeat the book’s HTTP check from the separate client to verify the network path.
- **Cleanup · Consult your starting state.** Check the default-site link and firewall rules you recorded before the exercise. Reverse the project changes described in the book and preserve any configuration that was already there.

## Work through the firewall and cleanup checkpoints

### Phase 12 · Check SSH on both sides of enabling UFW

Before enabling UFW, confirm on the guest that the rules allow the SSH port the guest actually listens on. Keep the console and the current login available. After enabling UFW, open a **new** SSH connection from the client. An existing session staying open does not establish that a new connection can get through.

### Failure Lab 6 · Compare the same request three times

Use the same client and server address for the HTTP test before removing the rule, after removing it, and after restoring it. Expect the VERIQTA page on the first and third checks. During the block, the request should fail to connect from the client while the server’s loopback request can still work. If the first client check already fails, resolve it before removing the rule. If the client still gets the page during the block, check for another rule that allows its traffic before drawing a conclusion.

### Section 25, Step 6 · Restore the packaged default link if your baseline calls for it

Run the book’s conditional check from `~/production-web-server`, where the relative `evidence/` path points to your saved baseline. The PDF can wrap a path at a hyphen. In the shell, keep `/etc/nginx/sites-available/default` and `/etc/nginx/sites-enabled/default` intact. If the baseline file is missing, locate it before proceeding. If it contains no saved default link, leave that link absent.

### If Nginx reports a port conflict

Use the chapter’s listener check on the server to identify the process holding port 80. Compare it with your before-state. If the listener belongs to a service you did not start for this exercise, stop and inspect it before changing anything. After recovery, verify the Nginx listener and the VERIQTA response again. A successful configuration test by itself cannot show that the running service has bound the port.
