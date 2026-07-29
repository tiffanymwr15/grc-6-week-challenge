# Tiffany Walker-Roper: A GRC Engineering Pipeline, Built in Public

## What this is

I built an end-to-end pipeline that takes a cloud resource from "it deploys" to "an auditor can traverse the control without trusting my word." Compliant Terraform, Rego policies that deny bad plans, a CI gate that blocks merge, Cosign-signed evidence with a verifiable chain of custody, native AWS monitoring, and an OSCAL map that points back to the signed bundle. Six weeks. One public repo. Evidence over adjectives.

## The pipeline

```
Terraform (W1) → Policy as code (W2) → CI gate (W3) → Signed evidence (W4)
    → CloudTrail + Security Hub (W5) → OSCAL mapping (W6)
```

| Week | What ships | Controls |
|------|------------|----------|
| 1 | Encrypted, non-public, tagged, logged S3 baseline | SC-28, AC-3, CM-6, AU-3 / AU-6 |
| 2 | Three Conftest/Rego namespaces that judge `plan.json` | Same, as executable policy |
| 3 | GitHub Actions `grc-gate` on every PR | Failed policy = failed check |
| 4 | Bundle + SHA-256 + Cosign keyless sign; `verify-evidence.sh` | Chain of custody |
| 5 | Multi-region CloudTrail + Security Hub NIST 800-53 Rev 5 | AU-2 / AU-10 / AU-12, RA-5 / SI-4 |
| 6 | OSCAL component + profile; portfolio case study | sc-28, ac-3, au-3, cm-6 mapped |

## Proof

- **Repo:** [tiffanymwr15/grc-6-week-challenge](https://github.com/tiffanymwr15/grc-6-week-challenge)
- **Green PR (compliant plan):** [#1](https://github.com/tiffanymwr15/grc-6-week-challenge/pull/1) — `grc-gate` passed
- **Red PR (broken SC-28):** [#2](https://github.com/tiffanymwr15/grc-6-week-challenge/pull/2) — `grc-gate` failed; branch protection blocks merge
- **Signed evidence PR:** [#3](https://github.com/tiffanymwr15/grc-6-week-challenge/pull/3) — Cosign keyless in CI
- **Policy tests:** `opa test week-2/policies/ -v` → 6/6 PASS
- **Evidence verification:** `./week-4/verify-evidence.sh week-4/evidence/evidence.tar.gz` → `CHAIN INTACT` (tampered copy fails integrity)
- **OSCAL validation:** `trestle validate` → `VALID` for [component](component-definitions/my-pipeline/component-definition.json) and [profile](profiles/grc-pipeline-controls/profile.json)
- **Traversal:** OSCAL `rel: evidence` href → Week 4 signed bundle → `CHAIN INTACT`

## What I would do next

Generate the Terraform plan in CI with GitHub OIDC instead of committing `plan.json`, so the gate always judges current infrastructure intent with no long-lived keys. Add the Object Lock evidence vault stretch so retention is as mathematical as the signature. Expand the Rego set beyond S3 into the rest of a real landing zone, and wire Security Hub findings into the same signed bundle path so monitoring evidence joins the custody chain automatically.

## What I learned

Match-by-reference at plan time matters more than matching bucket names — names do not exist yet when the gate has to decide. Keyless Cosign beats stored signing keys because the signature is bound to the workflow identity, not a secret you have to rotate and protect. And a red check that blocks merge is worth more than a finding you discover after apply: the control that never merges is the one that actually held.
