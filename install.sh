#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_SKILL="$SCRIPT_DIR/vnuis-latex-report"
TARGET_ROOT="$HOME/.gemini/config/skills"
TARGET_SKILL="$TARGET_ROOT/vnuis-latex-report"

if [ ! -d "$SOURCE_SKILL" ]; then
  echo "Khong tim thay thu muc nguon skill tai: $SOURCE_SKILL" >&2
  exit 1
fi

mkdir -p "$TARGET_ROOT"
rm -rf "$TARGET_SKILL"
cp -R "$SOURCE_SKILL" "$TARGET_SKILL"

echo "[OK] Da cai dat thanh cong Skill 'vnuis-latex-report' vao: $TARGET_SKILL"
echo "Mo Antigravity o bat ky du an nao va nhan yeu cau viet bao cao LaTeX de su dung ngay."
