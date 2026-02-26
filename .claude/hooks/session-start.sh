#!/bin/bash
set -euo pipefail

# Only run in Claude Code remote (web) sessions
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Verify all skill reference files are present
SKILL_DIR="${CLAUDE_PROJECT_DIR:-.}"
REFERENCES_DIR="$SKILL_DIR/references"

required_files=(
  "SKILL.md"
  "references/decisions.md"
  "references/systems.md"
  "references/statistics.md"
  "references/strategy.md"
  "references/psychology.md"
  "references/networks.md"
  "references/algorithms.md"
  "references/risk.md"
  "references/learning.md"
  "references/economics.md"
  "references/combinations.md"
)

missing=0
for f in "${required_files[@]}"; do
  if [ ! -f "$SKILL_DIR/$f" ]; then
    echo "WARNING: Missing skill file: $f" >&2
    missing=$((missing + 1))
  fi
done

if [ "$missing" -gt 0 ]; then
  echo "ERROR: $missing required skill file(s) missing. Skill may not work correctly." >&2
  exit 1
fi

echo "Model Thinking skill ready: all $(echo "${required_files[@]}" | wc -w) reference files present."

# Export skill path so the session knows where to find references
echo "export MODEL_THINKING_SKILL_DIR=\"$SKILL_DIR\"" >> "${CLAUDE_ENV_FILE:-/dev/null}"
