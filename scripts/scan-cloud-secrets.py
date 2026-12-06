#!/usr/bin/env python3
"""Fail if tracked files include live cloud state or real AWS account IDs.

Same command locally and in CI:

    python3 scripts/scan-cloud-secrets.py

Findings report the path and the fix, never the secret value.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys

PLACEHOLDER_ACCOUNT = "000000000000"

# Terraform state, backups, and generic cloud state dumps (e.g. state.json).
STATE_SUFFIXES = (".tfstate", ".tfstate.backup")
STATE_NAMES = frozenset({"state.json"})

# 12-digit sequences that are not the documented placeholder.
ACCOUNT_ID_RE = re.compile(r"(?<![0-9])(?!000000000000)[0-9]{12}(?![0-9])")
# arn:partition:service:region:account-id:resource
ARN_ACCOUNT_RE = re.compile(
    r"arn:aws[-a-z]*:[^:\s]*:[^:\s]*:(?!000000000000)[0-9]{12}:"
)

BINARY_EXTENSIONS = (
    ".png",
    ".jpg",
    ".jpeg",
    ".gif",
    ".webp",
    ".pdf",
    ".zip",
    ".gz",
    ".tgz",
    ".woff",
    ".woff2",
    ".sig",
    ".bundle",
)


def git_ls_files() -> list[str]:
    output = subprocess.check_output(
        ["git", "ls-files", "-z"], stderr=subprocess.STDOUT
    )
    return [path for path in output.decode("utf-8", "surrogateescape").split("\0") if path]


def is_state_file(path: str) -> bool:
    name = os.path.basename(path)
    return path.endswith(STATE_SUFFIXES) or name in STATE_NAMES


def is_binary(path: str, data: bytes) -> bool:
    lower = path.lower()
    if lower.endswith(BINARY_EXTENSIONS) or lower.endswith(".tar.gz"):
        return True
    return b"\x00" in data


def main() -> int:
    try:
        files = git_ls_files()
    except subprocess.CalledProcessError as exc:
        sys.stderr.write("ERROR: git ls-files failed; run this from a git checkout.\n")
        sys.stderr.write(exc.output.decode("utf-8", "replace") if exc.output else "")
        return 2

    findings: list[str] = []

    for path in files:
        if is_state_file(path):
            findings.append(
                f"ERROR: tracked cloud state file: {path}\n"
                f"  Fix: remove it from the commit (git rm --cached -- {path}). "
                f"Do not commit Terraform state, *.tfstate.backup, or state.json; "
                f"they can contain live bucket names and ARNs. These paths are already listed in .gitignore."
            )
            continue

        if path.lower().endswith(BINARY_EXTENSIONS) or path.lower().endswith(".tar.gz"):
            continue

        try:
            with open(path, "rb") as handle:
                data = handle.read()
        except OSError as exc:
            findings.append(f"ERROR: could not read tracked file {path}: {exc}")
            continue

        if is_binary(path, data):
            continue

        try:
            text = data.decode("utf-8")
        except UnicodeDecodeError:
            text = data.decode("utf-8", "replace")

        arn_hits = len(ARN_ACCOUNT_RE.findall(text))
        account_hits = len(ACCOUNT_ID_RE.findall(text))
        # ARN matches already contain a 12-digit account ID; prefer the more
        # specific finding when both fire in the same file.
        if arn_hits:
            findings.append(
                f"ERROR: live-looking AWS ARN in tracked file: {path}\n"
                f"  Fix: replace real 12-digit account IDs inside ARNs with "
                f"{PLACEHOLDER_ACCOUNT} before committing. Do not commit live account identifiers."
            )
        elif account_hits:
            findings.append(
                f"ERROR: live-looking 12-digit AWS account ID in tracked file: {path}\n"
                f"  Fix: replace real 12-digit account IDs with {PLACEHOLDER_ACCOUNT} "
                f"before committing. Do not commit live account identifiers."
            )

    if findings:
        sys.stderr.write("\n\n".join(findings) + "\n")
        sys.stderr.write(
            f"\ncloud-secrets scan failed with {len(findings)} finding(s).\n"
        )
        return 1

    print("cloud-secrets scan passed (no tracked state files or live AWS account IDs).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
