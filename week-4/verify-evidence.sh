#!/usr/bin/env bash
# verify-evidence.sh <bundle.tar.gz>
# Proves an evidence bundle is intact and authentic.
# Expects sidecar files next to the bundle:
#   <bundle>.sha256
#   evidence.sig.bundle   (or <bundle-basename-without-.tar.gz>.sig.bundle)
set -euo pipefail

BUNDLE="${1:?usage: verify-evidence.sh <bundle.tar.gz>}"

if [[ ! -f "$BUNDLE" ]]; then
  echo "ERROR: bundle not found: $BUNDLE" >&2
  exit 1
fi

DIR="$(cd "$(dirname "$BUNDLE")" && pwd)"
BASE="$(basename "$BUNDLE")"
SIDECAR="${DIR}/${BASE}.sha256"

# Prefer the starter name evidence.sig.bundle; fall back to sibling naming.
if [[ -f "${DIR}/evidence.sig.bundle" ]]; then
  SIGBUNDLE="${DIR}/evidence.sig.bundle"
else
  SIGBUNDLE="${DIR}/${BASE%.tar.gz}.sig.bundle"
fi

# 1. INTEGRITY — recompute SHA-256 and compare to the sidecar.
echo "==> Integrity check"
if [[ ! -f "$SIDECAR" ]]; then
  echo "ERROR: SHA-256 sidecar missing: $SIDECAR" >&2
  exit 1
fi

if command -v sha256sum >/dev/null 2>&1; then
  ACTUAL="$(sha256sum "$BUNDLE" | awk '{print $1}')"
  EXPECTED="$(awk '{print $1}' "$SIDECAR")"
elif command -v shasum >/dev/null 2>&1; then
  ACTUAL="$(shasum -a 256 "$BUNDLE" | awk '{print $1}')"
  EXPECTED="$(awk '{print $1}' "$SIDECAR")"
else
  echo "ERROR: need sha256sum or shasum" >&2
  exit 1
fi

if [[ "$ACTUAL" != "$EXPECTED" ]]; then
  echo "ERROR: integrity failure — digest mismatch" >&2
  echo "  expected: $EXPECTED" >&2
  echo "  actual:   $ACTUAL" >&2
  exit 1
fi
echo "  digest OK ($ACTUAL)"

# 2. AUTHENTICITY — Cosign keyless verify against the Sigstore bundle.
echo "==> Authenticity check"
if [[ ! -f "$SIGBUNDLE" ]]; then
  echo "ERROR: Cosign signature bundle missing: $SIGBUNDLE" >&2
  exit 1
fi

if ! command -v cosign >/dev/null 2>&1; then
  echo "ERROR: cosign not on PATH" >&2
  exit 1
fi

# Pin issuer to GitHub Actions OIDC. Identity regexp covers this repo's workflows.
cosign verify-blob \
  --bundle "$SIGBUNDLE" \
  --certificate-oidc-issuer "https://token.actions.githubusercontent.com" \
  --certificate-identity-regexp "https://github.com/tiffanymwr15/grc-6-week-challenge/.github/workflows/.+" \
  "$BUNDLE"

echo
echo "CHAIN INTACT"
