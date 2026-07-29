# GRC Engineering Club — 6 Week Challenge

Six weeks of hands-on GRC engineering: build compliant infrastructure, automate the proof, and wire it into a pipeline that reads, gates, signs, and maps what you ship.

Part of the [GRC Engineering Club](https://www.patreon.com/GRCEngineeringClub) challenge series.

**Repo:** [tiffanymwr15/grc-6-week-challenge](https://github.com/tiffanymwr15/grc-6-week-challenge)  
**Case study:** [week-6/PORTFOLIO-CASE-STUDY.md](week-6/PORTFOLIO-CASE-STUDY.md)

## The pipeline

```
Week 1  Build     →  Compliant Terraform + plan.json evidence
Week 2  Gate      →  Rego policies judge the plan (Conftest)
Week 3  Automate  →  CI runs the gate on every PR
Week 4  Sign      →  Cosign keyless evidence + verify script
Week 5  Monitor   →  CloudTrail + Security Hub (tear down same day)
Week 6  Map       →  OSCAL component/profile + portfolio case study
```

## Weeks

| Week | Folder | Focus | Status |
|------|--------|-------|--------|
| 1 | [`week-1/`](week-1/) | Compliant Terraform + evidence | Complete |
| 2 | [`week-2/`](week-2/) | Rego + Conftest policies | Complete |
| 3 | [`week-3/`](week-3/) | GitHub Actions `grc-gate` | Complete |
| 4 | [`week-4/`](week-4/) | Signed evidence + verify | Complete |
| 5 | [`week-5/`](week-5/) | CloudTrail + Security Hub | Complete |
| 6 | [`week-6/`](week-6/) | OSCAL + portfolio case study | Complete |

## Demo PRs

| Path | PR |
|------|-----|
| Green gate | [#1](https://github.com/tiffanymwr15/grc-6-week-challenge/pull/1) |
| Red gate (blocked) | [#2](https://github.com/tiffanymwr15/grc-6-week-challenge/pull/2) |
| Cosign signing | [#3](https://github.com/tiffanymwr15/grc-6-week-challenge/pull/3) |

## Controls

| Control | Terraform / monitoring | Policy / OSCAL |
|---------|------------------------|----------------|
| **SC-28** | AES-256 on S3 | `compliance.sc28_aws` / OSCAL `sc-28` |
| **AC-3** | Public access block (4 flags) | `compliance.ac3_aws` / OSCAL `ac-3` |
| **CM-6** | Versioning + required tags | `compliance.cm6_aws` / OSCAL `cm-6` |
| **AU-3 / AU-6** | S3 access logging | OSCAL `au-3` |
| **AU-2 / AU-10 / AU-12** | CloudTrail + log validation | Week 5 |
| **RA-5 / SI-4** | Security Hub NIST 800-53 | Week 5 |

## Quick verify

```bash
# Week 2 policies
cd week-2 && opa test policies/ -v

# Week 4 chain of custody (after downloading a signed artifact)
./week-4/verify-evidence.sh week-4/evidence/evidence.tar.gz

# Week 6 OSCAL
cd week-6
trestle validate -f component-definitions/my-pipeline/component-definition.json
trestle validate -f profiles/grc-pipeline-controls/profile.json
```

Evidence published in this repo is **sanitized** (no real AWS account IDs or IAM principal IDs). See [week-5/evidence/README.md](week-5/evidence/README.md).

## Author

Tiffany Walker-Roper — [#GRCEngClubChallenge](https://www.linkedin.com/)
