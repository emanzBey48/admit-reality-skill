#!/usr/bin/env bash
set -euo pipefail

TARGET="antigravity"
LANG_OPT="en"
PROJECT_PATH=""
FORCE=0

usage() {
  cat <<'EOF'
Usage: install.sh --project <path> [--target <antigravity|codex|claude|cursor>] [--lang <en|tr>] [--force]

Install the admit-reality skill into a target AI agent workspace.

Options:
  --target <name>   Target agent: antigravity | codex | claude | cursor (default: antigravity)
  --lang <code>     Skill language: en | tr (default: en)
  --project <path>  Target workspace directory (required; created if missing)
  --force, -f       Overwrite existing installation at the target destination
  -h, --help        Show this help message and exit

Examples:
  ./install.sh --target antigravity --lang en --project /path/to/workspace
  ./install.sh --target claude --lang tr --project /path/to/workspace
  ./install.sh --target cursor --lang en --project /path/to/workspace --force
EOF
}

die() {
  printf 'Error: %s\n' "$1" >&2
  exit 1
}

to_lower() {
  printf '%s' "$1" | tr '[:upper:]' '[:lower:]'
}

require_arg_value() {
  local flag="$1"
  local remaining="$2"
  if [ "$remaining" -lt 2 ]; then
    die "Missing value for option: $flag"
  fi
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --target)
      require_arg_value "$1" "$#"
      TARGET="$2"
      shift 2
      ;;
    --target=*)
      TARGET="${1#*=}"
      shift
      ;;
    --lang)
      require_arg_value "$1" "$#"
      LANG_OPT="$2"
      shift 2
      ;;
    --lang=*)
      LANG_OPT="${1#*=}"
      shift
      ;;
    --project)
      require_arg_value "$1" "$#"
      PROJECT_PATH="$2"
      shift 2
      ;;
    --project=*)
      PROJECT_PATH="${1#*=}"
      shift
      ;;
    --force|-f)
      FORCE=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      die "Unknown option: $1 (run with --help for usage)"
      ;;
  esac
done

TARGET="$(to_lower "$TARGET")"
LANG_OPT="$(to_lower "$LANG_OPT")"

case "$TARGET" in
  antigravity|codex|claude|cursor) ;;
  *)
    die "Invalid --target '$TARGET'. Expected one of: antigravity, codex, claude, cursor."
    ;;
esac

case "$LANG_OPT" in
  en)
    SKILL_NAME="admit-reality"
    ;;
  tr)
    SKILL_NAME="admit-reality-tr"
    ;;
  *)
    die "Invalid --lang '$LANG_OPT'. Expected one of: en, tr."
    ;;
esac

if [ -z "$(printf '%s' "$PROJECT_PATH" | tr -d '[:space:]')" ]; then
  die "--project <path> is required. Run with --help for usage."
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
SOURCE_DIR="$SCRIPT_DIR/skills/$SKILL_NAME"
SOURCE_SKILL_FILE="$SOURCE_DIR/SKILL.md"

if [ ! -d "$SOURCE_DIR" ]; then
  die "Source skill directory not found: $SOURCE_DIR"
fi
if [ ! -f "$SOURCE_SKILL_FILE" ]; then
  die "Source SKILL.md not found: $SOURCE_SKILL_FILE"
fi

if [ -e "$PROJECT_PATH" ] && [ ! -d "$PROJECT_PATH" ]; then
  die "--project path points to an existing file; expected a directory: $PROJECT_PATH"
fi

if [ ! -d "$PROJECT_PATH" ]; then
  mkdir -p "$PROJECT_PATH"
  printf 'Created workspace directory: %s\n' "$PROJECT_PATH"
fi

RESOLVED_PROJECT="$(cd "$PROJECT_PATH" && pwd -P)"

case "$TARGET" in
  antigravity|codex)
    DEST_DIR="$RESOLVED_PROJECT/.agents/skills/$SKILL_NAME"
    DEST_FILE="$DEST_DIR/SKILL.md"
    ;;
  claude)
    DEST_DIR="$RESOLVED_PROJECT/.claude/skills/$SKILL_NAME"
    DEST_FILE="$DEST_DIR/SKILL.md"
    ;;
  cursor)
    DEST_DIR="$RESOLVED_PROJECT/.cursor/rules"
    DEST_FILE="$DEST_DIR/admit-reality.mdc"
    ;;
esac

write_cursor_mdc() {
  local src_file="$1"
  local dst_file="$2"
  local tmp_file="${dst_file}.tmp.$$"

  if ! LC_ALL=C awk '
    BEGIN {
      state = 0
      desc = ""
      in_body = 0
    }
    NR == 1 {
      sub(/^\357\273\277/, "")
    }
    {
      sub(/\r$/, "")
    }
    state == 0 {
      if ($0 == "---") {
        state = 1
        next
      }
      exit 2
    }
    state == 1 {
      if ($0 == "---") {
        if (desc == "") {
          exit 3
        }
        first = substr(desc, 1, 1)
        last = substr(desc, length(desc), 1)
        if ((first == "\"" && last == "\"") || (first == "\047" && last == "\047")) {
          if (length(desc) >= 2) {
            desc = substr(desc, 2, length(desc) - 2)
          }
        }
        gsub(/\\/, "\\\\", desc)
        gsub(/"/, "\\\"", desc)
        printf "---\n"
        printf "description: \"%s\"\n", desc
        printf "alwaysApply: false\n"
        printf "---\n\n"
        state = 2
        next
      }
      if ($0 ~ /^[[:space:]]*description[[:space:]]*:/) {
        line = $0
        sub(/^[[:space:]]*description[[:space:]]*:[[:space:]]*/, "", line)
        sub(/[[:space:]]+$/, "", line)
        desc = line
      }
      next
    }
    state == 2 {
      if (!in_body && $0 == "") {
        next
      }
      in_body = 1
      print $0
    }
    END {
      if (state != 2) {
        exit 2
      }
    }
  ' "$src_file" > "$tmp_file"; then
    rm -f "$tmp_file"
    die "Failed to parse YAML frontmatter or description from: $src_file"
  fi

  mv "$tmp_file" "$dst_file"
}

if [ "$TARGET" = "cursor" ]; then
  if [ -d "$DEST_FILE" ]; then
    die "Destination path is a directory, expected a file: $DEST_FILE"
  fi
  if [ -e "$DEST_FILE" ]; then
    if [ "$FORCE" -ne 1 ]; then
      die "Cursor rule already exists at '$DEST_FILE'. Re-run with --force to overwrite."
    fi
    printf 'Updating existing Cursor rule (--force): %s\n' "$DEST_FILE"
  fi

  mkdir -p "$DEST_DIR"
  write_cursor_mdc "$SOURCE_SKILL_FILE" "$DEST_FILE"
else
  if [ -e "$DEST_DIR" ] && [ ! -d "$DEST_DIR" ]; then
    die "Destination path is an existing file, expected a directory: $DEST_DIR"
  fi
  if [ -d "$DEST_DIR" ]; then
    if [ "$FORCE" -ne 1 ]; then
      die "Skill is already installed at '$DEST_DIR'. Re-run with --force to overwrite."
    fi
    printf 'Updating existing skill installation (--force): %s\n' "$DEST_DIR"
    rm -rf "$DEST_DIR"
  fi

  mkdir -p "$DEST_DIR"
  cp -R "$SOURCE_DIR/." "$DEST_DIR/"
fi

if [ ! -f "$DEST_FILE" ]; then
  die "Installation verification failed; missing expected file: $DEST_FILE"
fi

printf '\n'
printf 'Installed admit-reality skill successfully.\n'
printf '  Target : %s\n' "$TARGET"
printf '  Lang   : %s (%s)\n' "$LANG_OPT" "$SKILL_NAME"
printf '  Path   : %s\n' "$DEST_FILE"
printf '\n'
printf 'Example invocation:\n'
if [ "$TARGET" = "cursor" ]; then
  if [ "$LANG_OPT" = "tr" ]; then
    printf '  Use @admit-reality in Cursor chat (Turkish) to evaluate realistic admission odds for <University> (ED/RD) given your profile and financial aid tier.\n'
  else
    printf '  Use @admit-reality to evaluate my realistic admission odds for <University> (ED and RD) given my profile and financial aid need.\n'
  fi
else
  if [ "$LANG_OPT" = "tr" ]; then
    printf '  "Use the %s skill (Turkish) to evaluate realistic admission odds for <University> (ED and RD) given my profile and financial aid tier."\n' "$SKILL_NAME"
  else
    printf '  "Use the %s skill to evaluate my realistic admission odds for <University> (ED and RD) given my profile and need for full financial aid."\n' "$SKILL_NAME"
  fi
fi
