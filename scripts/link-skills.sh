#!/usr/bin/env bash
# Symlink every skill folder from this repo's skills/ and the private skills
# folder into ~/.claude/skills (Claude Code) and ~/.agents/skills (Codex).
# Refreshes links it made before; never touches real folders or other links.
set -euo pipefail

public="$(cd "$(dirname "$0")/.." && pwd)/skills"
private="$HOME/Personal/Programs/PrivateSkills"
targets=("$HOME/.claude/skills" "$HOME/.agents/skills")

seen=" "
for src in "$public"/*/ "$private"/*/; do
  [ -d "$src" ] || continue # glob matched nothing
  src="${src%/}"
  name="$(basename "$src")"
  if [[ "$seen" == *" $name "* ]]; then
    echo "WARN: '$name' is in both public and private; skipped $src" >&2
    continue
  fi
  seen+="$name "
  for t in "${targets[@]}"; do
    mkdir -p "$t"
    link="$t/$name"
    if [ -L "$link" ]; then
      case "$(readlink "$link")" in
        "$public"/* | "$private"/*) ln -sfn "$src" "$link" && echo "ok      $link" ;;
        *) echo "WARN: $link already links to $(readlink "$link"); skipped" >&2 ;;
      esac
    elif [ -e "$link" ]; then
      echo "WARN: $link is a real folder, not a link; skipped" >&2
    else
      ln -s "$src" "$link" && echo "linked  $link -> $src"
    fi
  done
done
