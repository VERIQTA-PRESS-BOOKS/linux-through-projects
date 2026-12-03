# Project 17 · Linux Network Services Infrastructure

First edition, Chapter 19. Prepare the five isolated Ubuntu guests and verify the management and lab adapters. Keep DHCP on the project’s isolated broadcast domain.

| Book step | Download | Target host or path |
| --- | --- | --- |
| Phase 28: Build a Network Validation Script | [validate-network.sh](scripts/validate-network.sh) | ns01 · /opt/veriqta-network/bin/validate-network.sh |
| Phase 29: Build a Client Validation Script | [network-check](scripts/network-check) | client01 · /usr/local/bin/network-check |

Use the book for setup, expected outcomes, recovery and cleanup. Copy only the file named at the current step.

The server validator reported 14 passes in the five-guest run. The client validator passed with the actual lab interface supplied. Use the chapter to identify your interface and repeat the verification after recovery.
