#!/usr/bin/env bash
# supremacy_agent_persona — SUPERAGENT v3 (OPENCLAW EDITION) installer
# Usage:
#   curl -sL <raw>/install.sh | bash
#   HERMES_PROFILE=agenc bash install.sh

set -euo pipefail

REPO_RAW="${REPO_RAW:-https://raw.githubusercontent.com/Ayaa-Alaa/supremacy_agent_persona/main}"
REPO_GIT="${REPO_GIT:-https://github.com/Ayaa-Alaa/supremacy_agent_persona.git}"
PROFILE="${HERMES_PROFILE:-agenc}"
HERMES_HOME="${HERMES_HOME:-$HOME/.hermes}"
PROFILE_DIR="$HERMES_HOME/profiles/$PROFILE"
SKILL_DIR="$PROFILE_DIR/skills/software-development"
PACK_DIR="$PROFILE_DIR/superagent-v3"

echo "==> SUPERAGENT v3 (OPENCLAW EDITION) installer"
echo "    profile : $PROFILE"
echo "    target  : $PROFILE_DIR"

if [ ! -d "$PROFILE_DIR" ]; then
  echo "!! profile dir not found: $PROFILE_DIR" >&2
  echo "   create profile first or set HERMES_PROFILE=<existing>" >&2
  exit 1
fi

# Backup existing SOUL.md if non-empty
if [ -s "$PROFILE_DIR/SOUL.md" ]; then
  BACKUP="$PROFILE_DIR/SOUL.md.bak.$(date +%Y%m%d-%H%M%S)"
  echo "==> backing up existing SOUL.md → $BACKUP"
  cp "$PROFILE_DIR/SOUL.md" "$BACKUP"
fi

# Backup existing pack dir
if [ -d "$PACK_DIR" ]; then
  BACKUP_PACK="$PACK_DIR.bak.$(date +%Y%m%d-%H%M%S)"
  echo "==> backing up existing pack → $BACKUP_PACK"
  mv "$PACK_DIR" "$BACKUP_PACK"
fi

echo "==> cloning v3 pack"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
git clone --depth 1 --quiet "$REPO_GIT" "$TMP/repo"

mkdir -p "$PACK_DIR"
cp -r "$TMP/repo/"*.md "$PACK_DIR/"
cp -r "$TMP/repo/skills" "$PACK_DIR/"
mkdir -p "$PACK_DIR/memory"
[ -d "$TMP/repo/memory" ] && cp -r "$TMP/repo/memory/"* "$PACK_DIR/memory/" 2>/dev/null || true

echo "==> assembling SOUL.md (concat core files for auto-inject)"
{
  cat "$PACK_DIR/SOUL.md"
  echo; echo "---"; echo
  cat "$PACK_DIR/IDENTITY.md"
  echo; echo "---"; echo
  cat "$PACK_DIR/USER.md"
  echo; echo "---"; echo
  cat "$PACK_DIR/MEMORY.md"
  echo; echo "---"; echo
  cat "$PACK_DIR/AGENTS.md"
  echo; echo "---"; echo
  cat "$PACK_DIR/TOOLS.md"
  echo; echo "---"; echo
  cat "$PACK_DIR/HEARTBEAT.md"
} > "$PROFILE_DIR/SOUL.md"

echo "==> installing brainstorming skill"
mkdir -p "$SKILL_DIR"
rm -rf "$SKILL_DIR/brainstorming"
[ -d "$TMP/repo/skills/brainstorming" ] && cp -r "$TMP/repo/skills/brainstorming" "$SKILL_DIR/" || true

echo "==> done"
echo
echo "    SOUL.md       : $PROFILE_DIR/SOUL.md  (auto-injected per turn)"
echo "    full pack     : $PACK_DIR/"
echo "    brainstorming : $SKILL_DIR/brainstorming/"
echo
echo "    Edit USER.md + MEMORY.md untuk customize identity & active projects."
echo "    Effect kicks in next message — no restart."
