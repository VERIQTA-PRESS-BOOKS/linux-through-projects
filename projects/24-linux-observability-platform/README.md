# Project 24 · Linux Observability Platform

First edition, Chapter 26. Complete the chapter’s isolated five-host setup, collection configuration and service checks. Run these files from the project workspace on the host listed.

| Book step | Download | Lab destination |
| --- | --- | --- |
| 14.1 Observability health script | [observability-health.sh](scripts/observability-health.sh) | `ADMIN01 · scripts/observability-health.sh` |
| 14.2 Validate configuration script | [validate-config.sh](scripts/validate-config.sh) | `OBS01 · scripts/validate-config.sh` |
| 14.3 Evidence collector | [collect-evidence.sh](scripts/collect-evidence.sh) | `ADMIN01 · scripts/collect-evidence.sh` |

The health script detected the exporter outage and passed after recovery. The configuration validator exited successfully on OBS01. The evidence collector wrote seven nonempty files from ADMIN01 with hosted addresses supplied. Sanitize evidence before sharing it.
