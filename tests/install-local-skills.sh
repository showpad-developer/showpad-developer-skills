#!/usr/bin/env bash
# Replace the published "showpad-developer-skills" marketplace with this local checkout.
# Usage: tests/install-local-skills.sh [--restore]
#   (default)   uninstall published plugins + marketplace, install from local repo
#   --restore   uninstall local version (note: re-adding the published one needs its source, see README)
set -uo pipefail

MARKETPLACE="showpad-developer-skills"
PLUGINS=(showpad-apps showpad-sdks)
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANIFEST="$REPO_ROOT/.claude-plugin/marketplace.json"

[[ -f "$MANIFEST" ]] || { echo "Missing $MANIFEST" >&2; exit 1; }

echo "==> Uninstalling existing plugins (ignoring ones not installed)"
for p in "${PLUGINS[@]}"; do
  claude plugin uninstall "$p@$MARKETPLACE" || true
done

echo "==> Removing existing marketplace '$MARKETPLACE' (ignoring if absent)"
claude plugin marketplace remove "$MARKETPLACE" || true

[[ "${1:-}" == "--restore" ]] && { echo "Local version removed."; exit 0; }

set -e
echo "==> Adding local marketplace from $REPO_ROOT"
claude plugin marketplace add "$MANIFEST"

echo "==> Installing plugins from local marketplace"
for p in "${PLUGINS[@]}"; do
  claude plugin install "$p@$MARKETPLACE"
done

echo "Done. Restart Claude Code sessions to pick up the local skills."
