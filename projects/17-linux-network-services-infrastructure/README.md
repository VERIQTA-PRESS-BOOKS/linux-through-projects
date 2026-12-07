# Project 17 · Linux Network Services Infrastructure

## 1. Prepare your lab

Use these files with Chapter 19. Prepare the five isolated Ubuntu guests and verify the management and lab adapters. Keep DHCP on the project’s isolated broadcast domain.

You’ll check DNS and DHCP from both ends. The server validator checks the service on `ns01`. The client validator checks what `client01` actually receives and resolves on the lab network.

## 2. Use the companion files

| Book step | Download | Target host or path |
| --- | --- | --- |
| Phase 28: Build a Network Validation Script | [validate-network.sh](scripts/validate-network.sh) | ns01 · /opt/veriqta-network/bin/validate-network.sh |
| Phase 29: Build a Client Validation Script | [network-check](scripts/network-check) | client01 · /usr/local/bin/network-check |

### Prepare and run each script

1. Open the file at the book step and on the host shown above. At Phase 28, open `sudo nano /opt/veriqta-network/bin/validate-network.sh` on `ns01`. Switch to `client01` for Phase 29. Identify the client’s actual lab interface using the chapter’s inspection step before passing it to `network-check`. You can use `vi` with the same path and privileges.
2. Paste the full script and save. In `nano`, use Ctrl+O, Enter and Ctrl+X. In `vi`, press `i` before pasting, then Esc, type `:wq` and press Enter.
3. Run `bash -n` followed by the saved script path, using the book’s access requirements. If it reports an error, compare your file with the download. Then apply the chapter’s execute permissions and use its run or service-start step.

## 3. Verify your result

Check that the client receives the expected lease and can resolve the chapter’s test names. Repeat the checks on both hosts after recovery before following the cleanup steps.
