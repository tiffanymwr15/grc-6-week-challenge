# Week 5: Turn On the Cameras

**Status: Complete**

Part of the [GRC Engineering Club 6-Week Challenge](../README.md).

## What you built

Multi-region CloudTrail (log file validation on) to a private encrypted bucket, plus Security Hub with NIST SP 800-53 Rev 5. Findings captured, then torn down the same day.

| Piece | Location |
|-------|----------|
| Terraform | [`main.tf`](main.tf) |
| Teardown | [`teardown.sh`](teardown.sh) |
| Findings evidence | [`evidence/security-hub-findings.json`](evidence/security-hub-findings.json) (50 findings) |

## Notes from this run

- Security Hub was already enabled → `terraform import aws_securityhub_account.this`
- NIST create timed out while `PENDING` but subscription existed in AWS
- Destroy cannot `DisableSecurityHub` on an **org Security Hub administrator** — remove Hub from state; unsubscribe NIST to stop check billing. CIS may pre-exist and stay.

## Done when

- [x] Multi-region CloudTrail + private encrypted log bucket (`aws:SourceArn`)
- [x] Security Hub + NIST 800-53 Rev 5 subscribed
- [x] `IsLogging: true` while up
- [x] Findings captured (`evidence/security-hub-findings.json` non-empty)
- [x] Week 5 resources destroyed / NIST unsubscribed (Hub left on as org admin)

## Previous / next

- [← Week 4: Evidence](../week-4/)
- [Week 6: Portfolio →](../week-6/)
