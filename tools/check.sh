#!/usr/bin/env bash
# Runs the same checks locally and in CI.
#
# Usage: tools/check.sh [revision-range]
# The commit hygiene check covers the given range, by default origin/main..HEAD
# when origin/main exists. Secret scanning (gitleaks) runs in CI only.
# Checks for code, dependencies and evaluations join here once the first
# experiment brings code (#2).
set -euo pipefail
cd "$(dirname "$0")/.."

echo "== GitHub Actions pinned to commit SHAs"
python3 tools/check_action_pins.py

echo "== Source files within 300 lines"
python3 tools/check_file_size.py

range="${1:-}"
if [ -z "$range" ] && git rev-parse --verify --quiet origin/main >/dev/null; then
  range="origin/main..HEAD"
fi
if [ -n "$range" ]; then
  echo "== Commit hygiene ($range)"
  python3 tools/check_commit_hygiene.py "$range"
fi
