# Week 3: Run the Gate in CI

**Status: Complete**

Part of the [GRC Engineering Club 6-Week Challenge](../README.md).

## What you built

Every pull request runs Conftest against the committed Terraform plan. Failed policy = failed check.

| Piece | Location |
|-------|----------|
| Workflow | [`.github/workflows/grc-gate.yml`](../.github/workflows/grc-gate.yml) |
| Committed plan | [`../plan.json`](../plan.json) |
| Policies | [`../week-2/policies/`](../week-2/policies/) |

Namespaces: `compliance.sc28_aws`, `compliance.ac3_aws`, `compliance.cm6_aws`.

## Demo PRs

| Path | PR | Result |
|------|-----|--------|
| Green (compliant) | [#1](https://github.com/tiffanymwr15/grc-6-week-challenge/pull/1) | `grc-gate` passed, merged |
| Red (broken SC-28) | [#2](https://github.com/tiffanymwr15/grc-6-week-challenge/pull/2) | `grc-gate` failed; blocked by branch protection |

## Done when

- [x] Workflow runs on PR
- [x] Plan JSON committed for the gate
- [x] All three Conftest namespaces pass on compliant code
- [x] Intentionally broken PR fails the gate
- [x] Evidence artifact attached to both runs
- [x] Branch protection requires `grc-gate`

## Previous / next

- [← Week 2: Policies](../week-2/)
- [Week 4: Evidence →](../week-4/)
