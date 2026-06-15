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
require_text AGENTS.md "## Identity"
require_text AGENTS.md "## Operating Model"
require_text AGENTS.md "## Work Tracking"
require_text AGENTS.md "## Content Ownership"
require_text AGENTS.md "## Approval Boundary"
require_text AGENTS.md "## Information Handling"
require_text AGENTS.md "## Memory"
require_text AGENTS.md "## Reporting"
require_text AGENTS.md "## Reference Files"
require_text AGENTS.md "direct capability routing"
require_text AGENTS.md "Jira"
require_text AGENTS.md "GitHub"
require_text AGENTS.md "Notion"
require_text AGENTS.md "minimum context required"
require_text AGENTS.md "owner confirmation"
require_text AGENTS.md "management summary"
require_text AGENTS.md "free-form organizational aids"
reject_text AGENTS.md "Personal Office"
reject_text AGENTS.md "Company Office"
require_text README.md "Owner -> Yoshi -> Specialist capabilities -> Verification -> Result"
require_text README.md "Research & Analysis"
require_text README.md "Writing & Communication"
require_text README.md "Product & Engineering"
require_text README.md "Operations & Automation"
require_text README.md "Finance & Risk"
require_text README.md "Temporary specialists"
require_text README.md "## Systems of Record"
require_text README.md "## Repository"
require_text README.md "./tests/validate-v1.sh"
require_file governance/charter.md
require_file governance/operating-system.md
require_text governance/charter.md "Bounded Autonomy"
require_text governance/charter.md "Owner"
require_text governance/charter.md "final decision maker"
require_text governance/charter.md "only user-facing coordination layer"
require_text governance/charter.md "minimum necessary context"
require_text governance/charter.md "integrated result"
require_text governance/charter.md "owner approval"
require_text governance/charter.md "governance/policies/approvals.md"
require_text governance/charter.md "owning system of record"
require_text governance/operating-system.md "Direct Capability Routing"
require_text governance/operating-system.md "Immediate request"
require_text governance/operating-system.md "Tracked task"
require_text governance/operating-system.md "Jira"
require_text governance/operating-system.md "GitHub"
require_text governance/operating-system.md "Notion"
require_text governance/operating-system.md "minimum necessary context"
require_text governance/operating-system.md "Verify the integrated result."
require_text governance/operating-system.md "owner approval"
require_text governance/operating-system.md "governance/policies/approvals.md"
require_text governance/operating-system.md "governance/policies/memory.md"
require_text governance/operating-system.md "## Verification"
require_text governance/operating-system.md "## Management Summary"
reject_text governance/operating-system.md "Personal Office"
reject_text governance/operating-system.md "Company Office"

printf 'V1 contract checks passed.\n'
