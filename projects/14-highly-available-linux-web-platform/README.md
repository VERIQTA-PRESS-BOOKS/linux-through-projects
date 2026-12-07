# Project 14 · Highly Available Linux Web Platform

## 1. Prepare your lab

Use these files with Chapter 16. Use the isolated Ubuntu lab defined in Chapter 16. Complete the Nginx, HAProxy and Keepalived setup and confirm VIP ownership before running these checks.

You’ll check two layers of availability. The backend test shows which Nginx servers answer through HAProxy. The client check shows whether the virtual IP (VIP) still provides a working entry point when ownership changes.

## 2. Use the companion files

| Book step | Download | Lab destination |
| --- | --- | --- |
| Phase 15: Create a Backend Test Script | [backend-test.sh](scripts/backend-test.sh) | `client01 · ~/high-availability-linux-platform/scripts/backend-test.sh` |
| Build a Final Health Script | [platform-health.sh](scripts/platform-health.sh) | `lb02 · ~/high-availability-linux-platform/scripts/platform-health.sh` |

### Prepare and run each script

1. Open the file at the book step and on the host shown above. On `client01`, open `nano ~/high-availability-linux-platform/scripts/backend-test.sh` at Phase 15. Later, open the health script’s listed destination on `lb02`. Use the VIP from your lab when the chapter asks for an address. You can use `vi` with the same path and privileges.
2. Paste the full script and save. In `nano`, use Ctrl+O, Enter and Ctrl+X. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.
3. Run `bash -n` followed by the saved script path, using the book’s access requirements. If it reports an error, compare your file with the download. Then apply the chapter’s execute permissions and use its run or service-start step.

## 3. Verify your result

Confirm both backends respond through the VIP. At the failover checkpoint, verify VIP ownership and repeat the request from `client01`. Check the response again after recovery before following the book’s cleanup.
