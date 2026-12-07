# Project 27 · Enterprise Linux Automation Platform

## 1. Prepare your lab

Use these files with Chapter 29. Complete the chapter inventory and SSH preparation. Run the report from the automation workspace on the controller.

You’ll check which machines Ansible will manage and which roles each machine will receive. Do this before applying changes.

## 2. Use the companion files

| Book step | Download | Lab destination |
| --- | --- | --- |
| 14.3 Build Python inventory reporter | [inventory_report.py](scripts/python/inventory_report.py) | `control01 · scripts/python/inventory_report.py` |

### Prepare the files

At Section 14.3, open `nano scripts/python/inventory_report.py` from the automation workspace on `control01`. Paste and save the full listing, then use the permission and run steps in Chapter 29. Use the same inventory you prepared for that chapter.

You can use `vi` with the same path and privileges. In `nano`, save with Ctrl+O, Enter and Ctrl+X. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.

## 3. Verify your result

Compare the resolved hosts and group memberships with your lab plan. Correct unexpected entries before deployment. Use the chapter’s deployment and verification steps once the report shows the intended targets.
