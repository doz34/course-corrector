#!/bin/bash
# Course Corrector v1 — One-command installer
# Installs to ~/.claude/skills/course-corrector/

set -e

TARGET="$HOME/.claude/skills/course-corrector"
SOURCE="$(cd "$(dirname "$0")" && pwd)"

echo "Course Corrector v1 — Installer"
echo "================================"
echo ""

# Remove existing installation
if [ -d "$TARGET" ]; then
  echo "Removing existing installation at $TARGET"
  rm -rf "$TARGET"
fi

# Create target directory
mkdir -p "$TARGET"

# Copy skill files
echo "Installing skill files..."
cp -r "$SOURCE/phases" "$TARGET/"
cp -r "$SOURCE/experts" "$TARGET/"
cp -r "$SOURCE/adapters" "$TARGET/"
cp -r "$SOURCE/templates" "$TARGET/"
cp -r "$SOURCE/scoring" "$TARGET/"
cp -r "$SOURCE/examples" "$TARGET/"
cp "$SOURCE/SKILL.md" "$TARGET/"
cp "$SOURCE/README.md" "$TARGET/"

# Remove installer and git metadata from target
rm -f "$TARGET/install.sh"
rm -rf "$TARGET/.git"

# Verify installation
echo ""
echo "Verifying installation..."

REQUIRED_FILES=(
  "SKILL.md"
  "phases/00-checkin.md"
  "phases/01-baseline.md"
  "phases/02-reality.md"
  "phases/03-gap-analysis.md"
  "phases/04-drift-diagnosis.md"
  "phases/05-correction.md"
  "phases/06-recalibration.md"
  "experts/alignment-auditor.md"
  "experts/drift-pathologist.md"
  "experts/risk-sentinel.md"
  "experts/trajectory-planner.md"
  "scoring/rubric.md"
  "templates/health-check.md"
  "templates/drift-report.md"
  "templates/correction-plan.md"
)

ALL_OK=true
for file in "${REQUIRED_FILES[@]}"; do
  if [ ! -f "$TARGET/$file" ]; then
    echo "  MISSING: $file"
    ALL_OK=false
  fi
done

# Count adapters
ADAPTER_COUNT=$(ls "$TARGET/adapters/"*.md 2>/dev/null | wc -l | tr -d ' ')

if [ "$ALL_OK" = true ] && [ "$ADAPTER_COUNT" -eq 6 ]; then
  echo "  All core files present"
  echo "  $ADAPTER_COUNT domain adapters installed"
  echo ""
  echo "Installation complete!"
  echo ""
  echo "Usage:"
  echo "  /course-corrector check"
  echo "  /course-corrector [project description]"
  echo ""
  echo "Works with Discovery Orchestrator artifacts in .discovery/"
else
  echo "  WARNING: Some files are missing"
  echo "  Adapters found: $ADAPTER_COUNT (expected: 6)"
  exit 1
fi
