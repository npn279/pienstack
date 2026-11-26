#!/usr/bin/env bash
set -euo pipefail

# Repository root: the physical directory that holds this script.
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

DRY_RUN=0
UNINSTALL=0
STATUS=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [--dry-run] [--uninstall]

Symlink every pien-* skill in this repository into the skills folder of
Claude Code, dsh, Codex and Cursor, when that tool is installed.

  --dry-run    print what would change, without changing anything
  --uninstall  remove this repository's skill symlinks from those tools
  -h, --help   show this help and exit
EOF
}

say() {
  if [ "$DRY_RUN" -eq 1 ]; then
    printf '[dry-run] %s\n' "$1"
  else
    printf '%s\n' "$1"
  fi
}

warn_conflict() {
  if [ "$DRY_RUN" -eq 1 ]; then
    printf '[dry-run] WARN %s exists and is not a symlink; skipped\n' "$1" >&2
  else
    printf 'WARN %s exists and is not a symlink; skipped\n' "$1" >&2
  fi
}

# Print the absolute path a symlink points to. Resolve it physically when the
# destination exists, so equivalent relative links still count as correct.
link_destination() {
  local link raw dest
  link=$1
  raw=$(readlink "$link")
  case "$raw" in
    /*) dest=$raw ;;
    *) dest=$(dirname "$link")/$raw ;;
  esac
  if [ -d "$dest" ]; then
    (cd "$dest" && pwd -P)
  else
    printf '%s\n' "$dest"
  fi
}

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    --uninstall) UNINSTALL=1 ;;
    -h|--help) usage; exit 0 ;;
    *)
      usage >&2
      exit 2
      ;;
  esac
done

# Every direct subfolder named pien-* that contains a SKILL.md.
SKILLS=()
for dir in "$REPO"/pien-*/; do
  [ -d "$dir" ] || continue
  name=${dir%/}
  name=${name##*/}
  [ -f "$dir/SKILL.md" ] && SKILLS+=("$name")
done

process_target() {
  local target tool tool_dir skills_dir display_dir
  local skill path expected dest
  local entry raw
  local ok=0 linked=0 pruned=0 unlinked=0

  target=$1
  tool=${target%%/*}
  tool_dir="$HOME/$tool"
  skills_dir="$HOME/$target"
  display_dir="~/$target"

  if [ ! -d "$tool_dir" ]; then
    printf 'skip %s (tool not installed)\n' "$display_dir"
    return 0
  fi

  if [ "$UNINSTALL" -eq 1 ]; then
    if [ -d "$skills_dir" ]; then
      for entry in "$skills_dir"/* "$skills_dir"/.[!.]* "$skills_dir"/..?*; do
        [ -L "$entry" ] || continue
        raw=$(readlink "$entry")
        case "$raw" in
          "$REPO"/*)
            say "unlink $display_dir/${entry##*/}"
            if [ "$DRY_RUN" -eq 0 ]; then
              rm -f "$entry"
            fi
            unlinked=$((unlinked + 1))
            ;;
        esac
      done
    fi
    printf '%s: %d unlinked\n' "$display_dir" "$unlinked"
    return 0
  fi

  if [ ! -d "$skills_dir" ]; then
    if [ "$DRY_RUN" -eq 0 ]; then
      mkdir -p "$skills_dir"
    fi
  fi

  # Prune dangling links that point into this repository.
  if [ -d "$skills_dir" ]; then
    for entry in "$skills_dir"/* "$skills_dir"/.[!.]* "$skills_dir"/..?*; do
      [ -L "$entry" ] || continue
      raw=$(readlink "$entry")
      case "$raw" in
        "$REPO"/*)
          if [ ! -e "$raw" ]; then
            say "prune $display_dir/${entry##*/}"
            if [ "$DRY_RUN" -eq 0 ]; then
              rm -f "$entry"
            fi
            pruned=$((pruned + 1))
          fi
          ;;
      esac
    done
  fi

  if [ "${#SKILLS[@]}" -gt 0 ]; then
    for skill in "${SKILLS[@]}"; do
      path="$skills_dir/$skill"
      expected="$REPO/$skill"

      if [ -L "$path" ]; then
        dest=$(link_destination "$path")
        if [ "$dest" = "$expected" ]; then
          ok=$((ok + 1))
        else
          say "relink $display_dir/$skill"
          if [ "$DRY_RUN" -eq 0 ]; then
            ln -sfn "$expected" "$path"
          fi
          linked=$((linked + 1))
        fi
      elif [ -e "$path" ]; then
        warn_conflict "$display_dir/$skill"
        STATUS=1
      else
        say "link $display_dir/$skill"
        if [ "$DRY_RUN" -eq 0 ]; then
          ln -s "$expected" "$path"
        fi
        linked=$((linked + 1))
      fi
    done
  fi

  printf '%s: %d ok, %d linked, %d pruned\n' \
    "$display_dir" "$ok" "$linked" "$pruned"
}

for target in .claude/skills .dsh/skills .codex/skills .cursor/skills; do
  process_target "$target"
done

exit "$STATUS"
