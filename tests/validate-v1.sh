#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$root"

require_file() {
  test -f "$1" || {
    printf 'missing required file: %s\n' "$1" >&2
    exit 1
  }
}

require_text() {
  file=$1
  text=$2
  grep -Fq "$text" "$file" || {
    printf 'missing required text in %s: %s\n' "$file" "$text" >&2
    exit 1
  }
}

reject_text() {
  file=$1
  text=$2
  if grep -Fiq "$text" "$file"; then
    printf 'forbidden text in %s: %s\n' "$file" "$text" >&2
    exit 1
  fi
}

require_file AGENTS.md
require_file README.md
require_text AGENTS.md "Yoshi"
require_text AGENTS.md "AI Lead"
require_text AGENTS.md "direct capability routing"
require_text AGENTS.md "Jira"
require_text AGENTS.md "GitHub"
require_text AGENTS.md "Notion"
reject_text AGENTS.md "Personal Office"
reject_text AGENTS.md "Company Office"

printf 'V1 contract checks passed.\n'
