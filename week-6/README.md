# Week 6: Speak the Auditor's Language

**Status: In progress** (OSCAL + case study drafted; publish to portfolio still yours)

Part of the [GRC Engineering Club 6-Week Challenge](../README.md).

## What you built

| Piece | Location |
|-------|----------|
| Component definition | [`component-definitions/my-pipeline/`](component-definitions/my-pipeline/) |
| Profile | [`profiles/grc-pipeline-controls/`](profiles/grc-pipeline-controls/) |
| Case study | [`PORTFOLIO-CASE-STUDY.md`](PORTFOLIO-CASE-STUDY.md) |

Controls mapped: sc-28, ac-3, au-3, cm-6. Evidence href → `../week-4/evidence/evidence.tar.gz`.

## Done when

- [x] `trestle validate` → VALID (component + profile)
- [x] Evidence link resolves; `verify-evidence.sh` → `CHAIN INTACT`
- [ ] Case study published on portfolio and links to the repo

## Validate

```bash
cd week-6
trestle validate -f component-definitions/my-pipeline/component-definition.json
trestle validate -f profiles/grc-pipeline-controls/profile.json
```

## Previous

- [← Week 5: Monitoring](../week-5/)
- [Challenge overview](../README.md)
