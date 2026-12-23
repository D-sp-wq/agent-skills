#!/usr/bin/env bash
# Install skills from this repository into a local agent skills directory.
#
# Usage:
#   ./scripts/install.sh --platform trae
#   ./scripts/install.sh --platform codex --skill frontend-design --force
#   ./scripts/install.sh --target ~/.dsh/skills
set -euo pipefail

PLATFORM="trae"
TARGET=""
SKILL=""
FORCE=0

usage() {
  cat <<'EOF'
Usage: install.sh [options]

Options:
  -p, --platform <name>   trae | codex | dsh | workbuddy | codeartsdoer | codeartswork | claude
  -t, --target <dir>      Custom target skills directory (overrides --platform)
  -s, --skill <name>      Install a single skill by directory name (default: all)
  -f, --force             Overwrite existing skills
  -h, --help              Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -p|--platform) PLATFORM="${2:-}"; shift 2 ;;
    -t|--target)   TARGET="${2:-}"; shift 2 ;;
    -s|--skill)    SKILL="${2:-}"; shift 2 ;;
    -f|--force)    FORCE=1; shift ;;
    -h|--help)     usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_ROOT="$REPO_ROOT/skills"

case "$PLATFORM" in
  trae)         DEFAULT_TARGET="$HOME/.trae-cn/skills" ;;
  codex)        DEFAULT_TARGET="$HOME/.codex/skills" ;;
  dsh)          DEFAULT_TARGET="$HOME/.dsh/skills" ;;
  workbuddy)    DEFAULT_TARGET="$HOME/.workbuddy/skills" ;;
  codeartsdoer) DEFAULT_TARGET="$HOME/.codeartsdoer/skills" ;;
  codeartswork) DEFAULT_TARGET="$HOME/.codeartswork/skills" ;;
  claude)       DEFAULT_TARGET="$HOME/.claude/skills" ;;
  *) echo "Unknown platform: $PLATFORM" >&2; exit 1 ;;
esac

TARGET="${TARGET:-$DEFAULT_TARGET}"
mkdir -p "$TARGET"

if [[ -n "$SKILL" ]]; then
  if [[ ! -d "$SKILLS_ROOT/$SKILL" ]]; then
    echo "No such skill: $SKILL" >&2
    exit 1
  fi
  dirs=("$SKILLS_ROOT/$SKILL")
else
  dirs=("$SKILLS_ROOT"/*)
fi

installed=0
skipped=0
for d in "${dirs[@]}"; do
  [[ -d "$d" ]] || continue
  name="$(basename "$d")"
  dest="$TARGET/$name"
  if [[ -e "$dest" && "$FORCE" -ne 1 ]]; then
    echo "skip (exists): $name  [use --force to overwrite]"
    skipped=$((skipped + 1))
    continue
  fi
  rm -rf "$dest"
  cp -R "$d" "$dest"
  echo "installed: $name -> $dest"
  installed=$((installed + 1))
done

echo
echo "Done. installed=$installed skipped=$skipped target=$TARGET"
echo "Restart your agent app (or start a new session) to load the new skills."
