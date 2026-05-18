#!/usr/bin/env bash
# supremacy_agent_persona installer
# Usage: curl -sL <raw>/install.sh | bash
#        HERMES_PROFILE=agenc bash install.sh

set -euo pipefail

REPO_RAW="${REPO_RAW:-https://raw.githubusercontent.com/REPLACE_OWNER/supremacy_agent_persona/main}"
REPO_GIT="${REPO_GIT:-https://github.com/REPLACE_OWNER/supremacy_agent_persona.git}"
PROFILE="${HERMES_PROFILE:-agenc}"
HERMES_HOME="${HERMES_HOME:-$HOME/.hermes}"
PROFILE_DIR="$HERMES_HOME/profiles/$PROFILE"
SKILL_DIR="$PROFILE_DIR/skills/software-development"

echo "==> supremacy_agent_persona installer"
echo "    profile: $PROFILE"
echo "    target:  $PROFILE_DIR"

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

echo "==> fetching SOUL.md"
curl -fsSL "$REPO_RAW/SOUL.md" -o "$PROFILE_DIR/SOUL.md"

echo "==> fetching brainstorming skill"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
git clone --depth 1 --quiet "$REPO_GIT" "$TMP/repo"
mkdir -p "$SKILL_DIR"
rm -rf "$SKILL_DIR/brainstorming"
cp -r "$TMP/repo/skills/brainstorming" "$SKILL_DIR/"

echo "==> done"
echo
echo "    SOUL.md       : $PROFILE_DIR/SOUL.md"
echo "    brainstorming : $SKILL_DIR/brainstorming/"
echo
echo "    Edit SOUL.md §1 (owner/chat ID) + §3 (akses spesifik lo)."
echo "    Effect kicks in next message — no restart needed."
