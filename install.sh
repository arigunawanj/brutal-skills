#!/usr/bin/env sh
# Install all or one standalone skill; never execute audits.
set -eu
REPO=arigunawanj/brutal-skills
MODE=global
SELECT=all
while [ "$#" -gt 0 ]; do
  case "$1" in
    --project) MODE=project; shift ;;
    --skill) [ "$#" -ge 2 ] || { echo "Missing skill name" >&2; exit 2; }; SELECT=$2; shift 2 ;;
    -h|--help) printf '%s\n' "Usage: sh install.sh [--project] [--skill brutal-research|brutal-product-audit|brutal-security-audit|brutal-qa-audit|brutal-marketing|brutal-content|brutal-code-review]"; exit 0 ;;
    *) echo "Unknown argument: $1" >&2; exit 2 ;;
  esac
done
case "$SELECT" in
  all) NAMES="brutal-research brutal-product-audit brutal-security-audit brutal-qa-audit brutal-marketing brutal-content brutal-code-review" ;;
  brutal-research|brutal-product-audit|brutal-security-audit|brutal-qa-audit|brutal-marketing|brutal-content|brutal-code-review) NAMES=$SELECT ;;
  *) echo "Unknown skill: $SELECT" >&2; exit 2 ;;
esac
SRC="$(cd "$(dirname "$0")" && pwd)/skills"
TMP=
trap '[ -z "$TMP" ] || rm -rf -- "$TMP"' 0
if [ ! -f "$SRC/brutal-research/SKILL.md" ]; then
  TMP=$(mktemp -d)
  curl -fsSL "https://github.com/$REPO/archive/refs/heads/main.tar.gz" -o "$TMP/archive.tgz"
  tar -xzf "$TMP/archive.tgz" -C "$TMP"
  SRC="$TMP/brutal-skills-main/skills"
fi
# Check all source paths before changing anything.
for NAME in $NAMES; do
  [ -f "$SRC/$NAME/SKILL.md" ] || { echo "Missing source skill: $NAME" >&2; exit 1; }
done
if [ "$MODE" = project ]; then BACKUP_ROOT="$PWD/.brutal-skills-backups"; else BACKUP_ROOT="$HOME/.brutal-skills-backups"; fi
install_to() {
  target=$1; agent=$2
  mkdir -p "$target"
  for name in $NAMES; do
    dest="$target/$name"
    # Prepare new copy before taking existing skill out of service.
    stage=$(mktemp -d "$target/.brutal-install.XXXXXXXX")
    cp -R "$SRC/$name/." "$stage/"
    if [ -e "$dest" ] || [ -L "$dest" ]; then
      mkdir -p "$BACKUP_ROOT"
      backup=$(mktemp -d "$BACKUP_ROOT/$agent-$name.XXXXXXXX")
      mv "$dest" "$backup/previous"
      echo "backup -> $backup/previous"
    fi
    mv "$stage" "$dest"
    echo "installed -> $dest"
  done
}
if [ "$MODE" = project ]; then
  install_to "$PWD/.claude/skills" claude
  install_to "$PWD/.agents/skills" agents
  install_to "$PWD/.gemini/skills" gemini
  install_to "$PWD/.agent/skills" antigravity
else
  install_to "$HOME/.claude/skills" claude
  install_to "$HOME/.agents/skills" agents
  install_to "$HOME/.gemini/skills" gemini
  install_to "$HOME/.gemini/antigravity/skills" antigravity
fi
