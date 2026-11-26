#!/usr/bin/env bash
set -euo pipefail

TARGET="antigravity"
LANG_OPT="en"
SKILL_OPT="all"
PROJECT_PATH=""
FORCE=0

usage() {
  cat <<'EOF'
Usage: install.sh --project <path> [--target <antigravity|codex|claude|cursor>] [--lang <en|tr>] [--skill <all|core|cv|country|cds|admissions|opportunity|prestige|roadmap|reddit|x|linkedin>] [--force]

Install the admit-reality v3.1 11-skill suite into a target AI agent workspace.

Options:
  --target <name>   Target agent: antigravity | codex | claude | cursor (default: antigravity)
  --lang <code>     Skill language: en | tr (default: en)
  --skill <name>    Skill subset: all | core | cv | country | cds | admissions | opportunity | prestige | roadmap | reddit | x | linkedin (default: all)
  --project <path>  Target workspace directory (required; created if missing)
  --force, -f       Overwrite existing installation(s) at the target destination
  -h, --help        Show this help message and exit

Examples:
  ./install.sh --target antigravity --lang en --skill all --project /path/to/workspace
  ./install.sh --target claude --lang tr --skill all --project /path/to/workspace --force
  ./install.sh --target cursor --lang en --skill linkedin --project /path/to/workspace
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

resolve_skill_name() {
  local key="$1"
  local suffix=""
  if [ "$LANG_OPT" = "tr" ]; then
    suffix="-tr"
  fi
  case "$key" in
    core)        printf 'admit-reality%s' "$suffix" ;;
    cv)          printf 'admit-cv-auditor%s' "$suffix" ;;
    country)     printf 'admit-country-researcher%s' "$suffix" ;;
    cds)         printf 'admit-cds-analyst%s' "$suffix" ;;
    admissions)  printf 'admit-admissions-officer%s' "$suffix" ;;
    opportunity) printf 'admit-opportunity-scout%s' "$suffix" ;;
    prestige)    printf 'admit-prestige-evaluator%s' "$suffix" ;;
    roadmap)     printf 'admit-roadmap-architect%s' "$suffix" ;;
    reddit)      printf 'admit-reddit-scout%s' "$suffix" ;;
    x)           printf 'admit-x-scout%s' "$suffix" ;;
    linkedin)    printf 'admit-linkedin-scout%s' "$suffix" ;;
    *)           die "Unknown skill selector: $key" ;;
  esac
}

render_cursor_mdc() {
  local src_file="$1"
  local dst_file="$2"

  LC_ALL=C awk '
    BEGIN {
      state = 0
      desc = ""
      in_desc = 0
      multi_desc = ""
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
        if (in_desc && desc == "" && multi_desc != "") {
          desc = multi_desc
        }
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
      if (in_desc) {
        if ($0 ~ /^[[:space:]]+[^[:space:]]/) {
          part = $0
          sub(/^[[:space:]]+/, "", part)
          sub(/[[:space:]]+$/, "", part)
          multi_desc = (multi_desc == "" ? part : multi_desc " " part)
          next
        } else {
          if (multi_desc != "") {
            desc = multi_desc
          }
          in_desc = 0
        }
      }
      if (desc == "" && $0 ~ /^[[:space:]]*description[[:space:]]*:/) {
        line = $0
        sub(/^[[:space:]]*description[[:space:]]*:[[:space:]]*/, "", line)
        sub(/[[:space:]]+$/, "", line)
        if (line == ">" || line == ">-" || line == "|" || line == "|-" || line == "") {
          in_desc = 1
          multi_desc = ""
        } else {
          desc = line
        }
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
  ' "$src_file" > "$dst_file"
}

write_cursor_mdc() {
  local src_file="$1"
  local dst_file="$2"
  local tmp_file="${dst_file}.tmp.$$"

  if ! render_cursor_mdc "$src_file" "$tmp_file"; then
    rm -f "$tmp_file"
    die "Failed to parse YAML frontmatter or description from: $src_file"
  fi

  mv "$tmp_file" "$dst_file"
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
    --skill)
      require_arg_value "$1" "$#"
      SKILL_OPT="$2"
      shift 2
      ;;
    --skill=*)
      SKILL_OPT="${1#*=}"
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
SKILL_OPT="$(to_lower "$SKILL_OPT")"

case "$TARGET" in
  antigravity|codex|claude|cursor) ;;
  *)
    die "Invalid --target '$TARGET'. Expected one of: antigravity, codex, claude, cursor."
    ;;
esac

case "$LANG_OPT" in
  en|tr) ;;
  *)
    die "Invalid --lang '$LANG_OPT'. Expected one of: en, tr."
    ;;
esac

case "$SKILL_OPT" in
  all)
    SKILL_KEYS="core cv country cds admissions opportunity prestige roadmap reddit x linkedin"
    ;;
  core|cv|country|cds|admissions|opportunity|prestige|roadmap|reddit|x|linkedin)
    SKILL_KEYS="$SKILL_OPT"
    ;;
  *)
    die "Invalid --skill '$SKILL_OPT'. Expected one of: all, core, cv, country, cds, admissions, opportunity, prestige, roadmap, reddit, x, linkedin."
    ;;
esac

if [ -z "$(printf '%s' "$PROJECT_PATH" | tr -d '[:space:]')" ]; then
  die "--project <path> is required. Run with --help for usage."
fi

if [ -e "$PROJECT_PATH" ] && [ ! -d "$PROJECT_PATH" ]; then
  die "--project path points to an existing file; expected a directory: $PROJECT_PATH"
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
PRECHECK_PROJECT=""
if [ -d "$PROJECT_PATH" ]; then
  PRECHECK_PROJECT="$(cd "$PROJECT_PATH" && pwd -P)"
fi

# Pre-flight validation across all selected skills before mutating workspace
for KEY in $SKILL_KEYS; do
  SKILL_NAME="$(resolve_skill_name "$KEY")"
  SOURCE_DIR="$SCRIPT_DIR/skills/$SKILL_NAME"
  SOURCE_SKILL_FILE="$SOURCE_DIR/SKILL.md"

  if [ ! -d "$SOURCE_DIR" ]; then
    die "Source skill directory not found: $SOURCE_DIR"
  fi
  if [ ! -f "$SOURCE_SKILL_FILE" ]; then
    die "Source SKILL.md not found: $SOURCE_SKILL_FILE"
  fi

  if [ "$TARGET" = "cursor" ]; then
    if ! render_cursor_mdc "$SOURCE_SKILL_FILE" /dev/null; then
      die "Failed to parse YAML frontmatter or description from: $SOURCE_SKILL_FILE"
    fi
  fi

  if [ -n "$PRECHECK_PROJECT" ]; then
    case "$TARGET" in
      antigravity|codex)
        CHECK_DIR="$PRECHECK_PROJECT/.agents/skills/$SKILL_NAME"
        if [ -e "$CHECK_DIR" ] && [ ! -d "$CHECK_DIR" ]; then
          die "Destination path is an existing file, expected a directory: $CHECK_DIR"
        fi
        if [ -d "$CHECK_DIR" ] && [ "$FORCE" -ne 1 ]; then
          die "Skill '$SKILL_NAME' is already installed at '$CHECK_DIR'. Re-run with --force to overwrite."
        fi
        ;;
      claude)
        CHECK_DIR="$PRECHECK_PROJECT/.claude/skills/$SKILL_NAME"
        if [ -e "$CHECK_DIR" ] && [ ! -d "$CHECK_DIR" ]; then
          die "Destination path is an existing file, expected a directory: $CHECK_DIR"
        fi
        if [ -d "$CHECK_DIR" ] && [ "$FORCE" -ne 1 ]; then
          die "Skill '$SKILL_NAME' is already installed at '$CHECK_DIR'. Re-run with --force to overwrite."
        fi
        ;;
      cursor)
        CHECK_FILE="$PRECHECK_PROJECT/.cursor/rules/${SKILL_NAME}.mdc"
        if [ -d "$CHECK_FILE" ]; then
          die "Destination path is a directory, expected a file: $CHECK_FILE"
        fi
        if [ -e "$CHECK_FILE" ] && [ "$FORCE" -ne 1 ]; then
          die "Cursor rule already exists at '$CHECK_FILE'. Re-run with --force to overwrite."
        fi
        ;;
    esac
  fi
done

if [ ! -d "$PROJECT_PATH" ]; then
  mkdir -p "$PROJECT_PATH"
  printf 'Created workspace directory: %s\n' "$PROJECT_PATH"
fi

RESOLVED_PROJECT="$(cd "$PROJECT_PATH" && pwd -P)"
INSTALLED_COUNT=0
INSTALLED_LINES=""

for KEY in $SKILL_KEYS; do
  SKILL_NAME="$(resolve_skill_name "$KEY")"
  SOURCE_DIR="$SCRIPT_DIR/skills/$SKILL_NAME"
  SOURCE_SKILL_FILE="$SOURCE_DIR/SKILL.md"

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
      DEST_FILE="$DEST_DIR/${SKILL_NAME}.mdc"
      ;;
  esac

  if [ "$TARGET" = "cursor" ]; then
    if [ -e "$DEST_FILE" ]; then
      printf 'Updating existing Cursor rule (--force): %s\n' "$DEST_FILE"
    fi
    mkdir -p "$DEST_DIR"
    write_cursor_mdc "$SOURCE_SKILL_FILE" "$DEST_FILE"
  else
    if [ -d "$DEST_DIR" ]; then
      printf 'Updating existing skill installation (--force): %s\n' "$DEST_DIR"
      rm -rf "$DEST_DIR"
    fi
    mkdir -p "$DEST_DIR"
    cp -R "$SOURCE_DIR/." "$DEST_DIR/"
  fi

  if [ ! -f "$DEST_FILE" ]; then
    die "Installation verification failed; missing expected file: $DEST_FILE"
  fi

  INSTALLED_COUNT=$((INSTALLED_COUNT + 1))
  INSTALLED_LINES="${INSTALLED_LINES}    - ${SKILL_NAME} -> ${DEST_FILE}
"
done

CORE_SKILL_NAME="$(resolve_skill_name "core")"

printf '\n'
printf 'Installed admit-reality v3.1 skill(s) successfully.\n'
printf '  Target    : %s\n' "$TARGET"
printf '  Lang      : %s\n' "$LANG_OPT"
printf '  Selection : %s (%d skill(s))\n' "$SKILL_OPT" "$INSTALLED_COUNT"
printf '%s' "$INSTALLED_LINES"
printf '\n'
printf 'Example invocation:\n'
if [ "$TARGET" = "cursor" ]; then
  if [ "$LANG_OPT" = "tr" ]; then
    printf '  Use @%s in Cursor chat (Turkish) to evaluate realistic admission odds across Plan A/B/C given your profile and financial aid tier.\n' "$CORE_SKILL_NAME"
  else
    printf '  Use @%s to evaluate my realistic admission odds across Plan A/B/C given my profile and financial aid need.\n' "$CORE_SKILL_NAME"
  fi
else
  if [ "$LANG_OPT" = "tr" ]; then
    printf '  "Use the %s skill (Turkish) to evaluate realistic admission odds across Plan A/B/C given my profile and financial aid tier."\n' "$CORE_SKILL_NAME"
  else
    printf '  "Use the %s skill to evaluate my realistic admission odds across Plan A/B/C given my profile and need for full financial aid."\n' "$CORE_SKILL_NAME"
  fi
fi
