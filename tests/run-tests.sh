#!/usr/bin/env bash
# Run the test suite in tests/ against the local skills (not the installed marketplace release).
# `claude plugin eval` needs a folder with .claude-plugin/plugin.json, and this repo only has a
# marketplace.json, so the skills and test cases are copied into a temporary plugin folder first.
# Usage: tests/run-tests.sh [extra `claude plugin eval` options, e.g. --case 02-shared-html --runs 1]
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

mkdir -p "$work/.claude-plugin"
printf '{"name":"showpad-developer-skills-local","version":"0.0.0-local","description":"Local skills under test"}\n' \
  > "$work/.claude-plugin/plugin.json"
cp -R "$repo/skills" "$work/skills"
rsync -a --exclude results --exclude run-tests.sh --exclude README.md "$repo/tests/" "$work/tests/"

results="$repo/tests/results/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$results"

cd "$work"
claude plugin eval . --eval-dir tests --ablation none --no-publish --output-dir "$results" "$@"
