# Disaster Recovery Runbook

Copy the relevant template into your project documentation. Replace every bracketed field with actual information or mark it Not applicable with a reason. Use the following common header for every record. Identifiers below are suggested local conventions, not claims about existing companion repository filenames.

| Field | Value |
|---|---|
| Document ID / revision | [ ] |
| Project / chapter | [ ] |
| Environment / build revision | [ ] |
| Author / reviewer | [ ] |
| Created / updated (UTC) | [ ] |
| Status | Draft / Reviewed / Accepted / Superseded |

Use Pass, Fail, Blocked, Not run or Not applicable for test outcomes. A planned result is not an observed result. Do not publish credentials, private keys, tokens, unredacted sensitive logs or personal data. Preserve original evidence in restricted storage and publish separately sanitized copies. In a solo lab, one person may perform multiple roles; record that limitation rather than inventing reviewers.

Separate restoration, replication, promotion and failback. Define the recovery clock and the data-loss measurement method before testing. Never promote a standby while an unfenced primary can still accept writes.

**Disaster declaration criteria / authority:** [ ]

**Workload, dependencies and recovery priority:** [ ]

| Workload | Target RTO | Target RPO | Recovery method | Recovery point |
|---|---|---|---|---|
| [ ] | [ ] | [ ] | [ ] | [ ] |

**Backup location / credential access procedure / integrity checks:** [ ]

**Primary isolation and fencing evidence:** [ ]

| Step | Target | Recovery action | Gate / abort condition | Evidence |
|---|---|---|---|---|
| 1 | [ ] | [ ] | [ ] | [ ] |

**Client cutover and application/data acceptance:** [ ]

**RTO clock start / accepted recovery time / elapsed duration:** [ ]

**Disaster time / latest verified recoverable data point / measured gap:** [ ]

**Failback, reconciliation and re-establishment of protection:** [ ]

**Exercise limitations and next rehearsal:** [ ]
