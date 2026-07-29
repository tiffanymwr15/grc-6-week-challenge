# Week 3: Run the Gate in CI

**Status: In progress**

Part of the [GRC Engineering Club 6-Week Challenge](../README.md).

Follow the starter in [`week-3/`](week-3/) (nested starter brief).

## What this week adds

Week 1 built compliant infrastructure. Week 2 wrote policies that judge a plan. Week 3 **automates** that judgment: every change runs through Conftest in GitHub Actions before merge.

## Starter checklist (Done when)

- [ ] Workflow runs on PR
- [ ] Plan JSON is generated/committed for the gate
- [ ] All three Conftest namespaces pass on compliant code
- [ ] Intentionally broken PR fails the gate
- [ ] Evidence artifact attached to both runs
- [ ] Branch protection requires `grc-gate`

## Layout in this repo

| Starter name | Here |
|--------------|------|
| `plan.json` | [`../plan.json`](../plan.json) (from Week 1) |
| `policies/` | [`../week-2/policies/`](../week-2/policies/) |
| `.github/workflows/grc-gate.yml` | [`../.github/workflows/grc-gate.yml`](../.github/workflows/grc-gate.yml) |

Namespaces: `compliance.sc28_aws`, `compliance.ac3_aws`, `compliance.cm6_aws`.

## Previous / next

- [← Week 2: Policies](../week-2/)
- [Week 4: Evidence →](../week-4/)
