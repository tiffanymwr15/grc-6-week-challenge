# Week 4: Evidence as an Artifact

**Status: In progress**

Part of the [GRC Engineering Club 6-Week Challenge](../README.md).

Follow the starter in [`week-4/`](week-4/).

## What this week adds

Plans and policy results are evidence. Week 4 treats them like artifacts: bundle, hash, Cosign keyless sign, and verify so an auditor can prove the chain without trusting you.

## Starter checklist (Done when)

- [ ] Signing step in CI (bundle + SHA-256 + Cosign keyless)
- [ ] `verify-evidence.sh` integrity + authenticity → `CHAIN INTACT`
- [ ] Tamper test: modified bundle fails; clean bundle passes
- [ ] Skip stretch: Object Lock vault

## Files

| Piece | Location |
|-------|----------|
| Workflow signing steps | [`../.github/workflows/grc-gate.yml`](../.github/workflows/grc-gate.yml) |
| Verify script | [`verify-evidence.sh`](verify-evidence.sh) |

## Previous / next

- [← Week 3: CI](../week-3/)
- [Week 5: Monitoring →](../week-5/)
