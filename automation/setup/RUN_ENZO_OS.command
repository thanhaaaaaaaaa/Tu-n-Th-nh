#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"

echo "=== Enzo OS ==="
echo
echo "Opening Enzo OS folder..."
open "$ROOT_DIR"

echo
echo "Useful files:"
echo "- README.md"
echo "- ROADMAP.md"
echo "- docs/KNOWLEDGE_BASE_GUIDE.md"
echo "- AI/CEO/mission.md"
echo
echo "You can now tell Codex:"
echo "Doc toan bo thu muc Enzo-OS va xay module tiep theo."
echo
read -r -p "Press Enter to close..."

