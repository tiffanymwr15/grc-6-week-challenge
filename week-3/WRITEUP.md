# Week 3 writeup

A GitHub Actions workflow (`grc-gate`) installs a pinned Conftest release and evaluates the committed Terraform plan against the three Week 2 namespaces (`compliance.sc28_aws`, `compliance.ac3_aws`, `compliance.cm6_aws`). Results land in `evidence/conftest-results.json` and upload as a build artifact with `if: always()`, so failed runs still leave proof. Branch protection requires the check, so a red PR that breaks SC-28, AC-3, or CM-6 cannot merge. The gate replaces "I ran Conftest locally" with a reproducible pipeline judgment on every change.
