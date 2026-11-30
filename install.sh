#!/usr/bin/env bash
# learn-by-building-skills installer (macOS, Linux, WSL, Git Bash)
#
# Installs every folder in ./skills into your personal skills directory so the
# skills work in ALL your projects, then creates ~/.ai-learning from the templates.
#
# Usage:
#   ./install.sh              symlink skills (git pull = instant updates)
#   ./install.sh --copy       copy skills instead (re-run after git pull)
#   ./install.sh --force      replace an existing skill with the same name
#   ./install.sh --uninstall  remove the skills this repo installed (keeps your logs)
#
# Env overrides:
#   SKILLS_DIR        default: ~/.copilot/skills
#   AI_LEARNING_DIR   default: ~/.ai-learning

set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DEST="${SKILLS_DIR:-$HOME/.copilot/skills}"
LEARN_DEST="${AI_LEARNING_DIR:-$HOME/.ai-learning}"
MARKER=".installed-by-learn-by-building-skills"
MODE="link"
ACTION="install"
FORCE=0

usage() {
  sed -n '2,16p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
}

for arg in "$@"; do
  case "$arg" in
    --copy) MODE="copy" ;;
    --uninstall) ACTION="uninstall" ;;
    --force) FORCE=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; usage; exit 1 ;;
  esac
done

shopt -s nullglob
skills=("$SRC"/skills/*/)
if [ ${#skills[@]} -eq 0 ]; then
  echo "No skills found in $SRC/skills" >&2
  exit 1
fi

# ---------- uninstall ----------
if [ "$ACTION" = "uninstall" ]; then
  for dir in "${skills[@]}"; do
    name="$(basename "${dir%/}")"
    target="$SKILLS_DEST/$name"
    if [ -L "$target" ]; then
      rm "$target"
      echo "removed  $name"
    elif [ -d "$target" ] && { [ -f "$target/$MARKER" ] || [ "$FORCE" = 1 ]; }; then
      rm -rf "$target"
      echo "removed  $name"
    elif [ -e "$target" ]; then
      echo "skip     $name (not installed by this repo; use --force)"
    fi
  done
  echo "Learning logs in $LEARN_DEST were kept."
  exit 0
fi

# ---------- install skills ----------
mkdir -p "$SKILLS_DEST"
for dir in "${skills[@]}"; do
  dir="${dir%/}"
  name="$(basename "$dir")"
  target="$SKILLS_DEST/$name"

  if [ ! -f "$dir/SKILL.md" ]; then
    echo "skip     $name (no SKILL.md)"
    continue
  fi

  if [ -L "$target" ]; then
    rm "$target"
  elif [ -e "$target" ]; then
    if [ -f "$target/$MARKER" ] || [ "$FORCE" = 1 ]; then
      rm -rf "$target"
    else
      echo "skip     $name (already exists and was not installed by this repo; use --force)"
      continue
    fi
  fi

  if [ "$MODE" = "link" ]; then
    if ln -s "$dir" "$target" 2>/dev/null && [ -L "$target" ]; then
      echo "linked   $name"
      continue
    fi
    echo "         symlink not available here, copying $name instead"
    rm -rf "$target"
  fi

  cp -R "$dir" "$target"
  touch "$target/$MARKER"
  echo "copied   $name"
done

# ---------- learning logs (never overwritten) ----------
mkdir -p "$LEARN_DEST"
for f in "$SRC"/learning-templates/*.md; do
  base="$(basename "$f")"
  if [ ! -e "$LEARN_DEST/$base" ]; then
    cp "$f" "$LEARN_DEST/$base"
    echo "created  $LEARN_DEST/$base"
  fi
done

echo
echo "Done. Skills:   $SKILLS_DEST"
echo "      Logs:     $LEARN_DEST"
echo "Restart VS Code (or reload the window), then type / in Copilot chat to find the skills."