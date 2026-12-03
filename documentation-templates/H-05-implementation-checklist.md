# Implementation Checklist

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

Create checkpoints before making changes. Each checkbox requires evidence or an explicit reason it does not apply. Stop when a prerequisite fails.

| Step ID | Action / target | Prerequisite | Expected result | Evidence / status |
|---|---|---|---|---|
| IMP-01 | Confirm host and scope | [ ] | Correct target | [ ] |
| IMP-02 | Capture baseline | [ ] | Baseline retained | [ ] |
| IMP-03 | Confirm recovery access and backup | [ ] | Recovery path available | [ ] |
| IMP-04 | Apply approved configuration | [ ] | Intended change only | [ ] |
| IMP-05 | Validate syntax and functionality | [ ] | Acceptance tests pass | [ ] |
| IMP-06 | Test controlled failure and recovery | [ ] | Expected behavior demonstrated | [ ] |
| IMP-07 | Document deviations and cleanup | [ ] | No unintended artifacts | [ ] |

**Stop conditions / rollback reference:** [ ]

**Outstanding items and approval:** [ ]
