#!/usr/bin/env bash
set -euo pipefail

rm -rf \
  "$HOME/.agents/skills/dob-impermanent-loss-calculator" \
  "$HOME/.codex/skills/dob-impermanent-loss-calculator" \
  "$HOME/.claude/skills/dob-impermanent-loss-calculator"

rm -f "$HOME/.local/bin/dob-impermanent-loss-calculator"

echo "Removed standalone installs for dob-impermanent-loss-calculator"
