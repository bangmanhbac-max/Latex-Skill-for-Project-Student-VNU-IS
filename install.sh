#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_SKILL="$SCRIPT_DIR/vnuis-latex-report"
SOURCE_RULE="$SCRIPT_DIR/rules/vnuis-latex-report.md"
TARGET_SKILL_ROOT="$HOME/.gemini/config/skills"
TARGET_SKILL="$TARGET_SKILL_ROOT/vnuis-latex-report"
TARGET_RULE_ROOT="$HOME/.gemini/config/rules"
TARGET_RULE="$TARGET_RULE_ROOT/vnuis-latex-report.md"

if [ ! -d "$SOURCE_SKILL" ]; then
  echo "Khong tim thay thu muc nguon skill tai: $SOURCE_SKILL" >&2
  exit 1
fi

mkdir -p "$TARGET_SKILL_ROOT" "$TARGET_RULE_ROOT"
rm -rf "$TARGET_SKILL"
cp -R "$SOURCE_SKILL" "$TARGET_SKILL"
if [ -f "$SOURCE_RULE" ]; then
  cp "$SOURCE_RULE" "$TARGET_RULE"
fi

echo "[OK] Da cai dat thanh cong Skill va Global Rule 'vnuis-latex-report':"
echo "     Skill: $TARGET_SKILL"
echo "     Rule:  $TARGET_RULE"
echo "Mo Antigravity o bat ky du an nao, go @vnuis-latex-report hoac nhan yeu cau viet bao cao LaTeX de dung ngay."
