# Week 4: Evidence as an Artifact

**Status: Complete**

Part of the [GRC Engineering Club 6-Week Challenge](../README.md).

## What you built

CI produces a signed evidence bundle. Anyone can verify integrity and authenticity without trusting you.

| Piece | Location |
|-------|----------|
| Bundle + hash + Cosign keyless sign | [`.github/workflows/grc-gate.yml`](../.github/workflows/grc-gate.yml) |
| Verify script | [`verify-evidence.sh`](verify-evidence.sh) |
| Signed sample from CI | [`evidence/`](evidence/) |

Demo PR: [#3](https://github.com/tiffanymwr15/grc-6-week-challenge/pull/3) (merged).

## Done when

- [x] Signing step in CI (bundle + SHA-256 + Cosign keyless)
- [x] `verify-evidence.sh` integrity + authenticity → `CHAIN INTACT`
- [x] Tamper test: modified bundle fails; clean bundle passes
- [x] Skipped stretch: Object Lock vault

## Previous / next

- [← Week 3: CI](../week-3/)
- [Week 5: Monitoring →](../week-5/)
