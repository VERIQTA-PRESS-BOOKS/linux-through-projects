# Project 04 · Linux Storage Management Environment

First edition, Chapter 6. Use the disposable Ubuntu 24.04 storage guest. Verify device identities and complete the four mounts in the chapter before using these checks. Take the recovery point the chapter specifies.

| Book step | Download | Lab destination |
| --- | --- | --- |
| PHASE 21: Build a Storage Health Script | [storage-health.sh](scripts/storage-health.sh) | `~/linux-storage-management/scripts/storage-health.sh` |
| Automated Validation Script | [storage-validation.sh](tests/storage-validation.sh) | `~/linux-storage-management/tests/storage-validation.sh` |

Copy the listing at the step shown and use the chapter’s account, permissions and run command. Record the observed results before proceeding.

The exact health report reached its completion marker. The validator passed all twelve checks against the four lab mount paths and detected the missing archive mount when it was unmounted. That run used disposable image-backed storage in a private mount namespace. See the chapter for attached-disk setup and reboot verification.
