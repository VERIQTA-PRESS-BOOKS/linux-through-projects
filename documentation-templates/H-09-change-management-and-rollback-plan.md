# Change Management and Rollback Plan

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

Define the smallest safe change and a credible reversal before execution. Data migrations may require a separate recovery strategy rather than a simple configuration rollback.

**Change ID / purpose / scope:** [ ]

**Affected services, users and failure domains:** [ ]

**Approved window / owner / communications:** [ ]

**Baseline, backups and recovery access:** [ ]

| Sequence | Target | Change | Validation gate | Evidence |
|---|---|---|---|---|
| 1 | [ ] | [ ] | [ ] | [ ] |

**Rollback trigger and decision deadline:** [ ]

| Rollback step | Target | Restore action | Verification |
|---|---|---|---|
| 1 | [ ] | [ ] | [ ] |

**Irreversible effects / data reconciliation:** [ ]

**Post-change monitoring and closure:** [ ]
