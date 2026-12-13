#!/usr/bin/env bash
# Links this repo into ~/.claude. Safe to run again.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

# link <target> <link>: never replaces something this repo did not create.
link() {
  if [ -L "$2" ] && [ "$(readlink "$2")" = "$1" ]; then return; fi
  if [ -e "$2" ] || [ -L "$2" ]; then
    echo "  skipped: $2 already exists"
    return
  fi
  ln -s "$1" "$2"
  echo "  linked:  $2"
}

link_skills() {
  mkdir -p "$1"
  # Drop links to skills that were removed from this repo.
  for old in "$1"/*; do
    if [ -L "$old" ] && [ ! -e "$old" ]; then
      case "$(readlink "$old")" in
        "$REPO"/skills/*) rm "$old"; echo "  removed: $old" ;;
      esac
    fi
  done
  for skill in "$REPO"/skills/*/; do
    skill="${skill%/}"
    link "$skill" "$1/$(basename "$skill")"
  done
}

mkdir -p "$CLAUDE_DIR"
link_skills "$CLAUDE_DIR/skills"

import="@$REPO/CLAUDE.md"
if ! grep -qxF "$import" "$CLAUDE_DIR/CLAUDE.md" 2>/dev/null; then
  printf '%s\n' "$import" >> "$CLAUDE_DIR/CLAUDE.md"
  echo "  added:   import in $CLAUDE_DIR/CLAUDE.md"
fi

# Adds our permission rules to the existing settings and keeps everything else.
if command -v jq >/dev/null; then
  settings="$CLAUDE_DIR/settings.json"
  [ -s "$settings" ] || echo '{}' > "$settings"
  merged="$(jq --slurpfile ours "$REPO/permissions.json" '
    reduce ("allow", "ask", "deny") as $k (.;
      .permissions[$k] = ((.permissions[$k] // []) as $old | $old + ($ours[0][$k] - $old)))
  ' "$settings")"
  if [ "$merged" != "$(jq . "$settings")" ]; then
    cp "$settings" "$settings.bak"
    printf '%s\n' "$merged" > "$settings"
    echo "  merged:  permissions into $settings (old copy: settings.json.bak)"
  fi
else
  echo "  skipped: permissions (jq is not installed)"
fi

echo "Done. Open a new session to pick up the changes."
