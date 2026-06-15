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
require_file governance/policies/approvals.md
require_file governance/policies/information.md
require_file governance/policies/memory.md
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
require_text governance/policies/approvals.md "# Approval Policy"
require_text governance/policies/approvals.md "## Autonomous"
require_text governance/policies/approvals.md "Yoshi may research, analyze, organize information, prepare drafts and plans, make reviewable and reversible workspace changes, invoke specialists, run tests and reviews, update tracked work, and surface risks or deadlines."
require_text governance/policies/approvals.md "## Approval Required"
require_text governance/policies/approvals.md "spending or committing money;"
require_text governance/policies/approvals.md "sending external communications as the owner or company;"
require_text governance/policies/approvals.md "publishing, deploying, or making an external commitment;"
require_text governance/policies/approvals.md "deleting data or performing an irreversible operation;"
require_text governance/policies/approvals.md "changing accounts, permissions, credentials, or security settings;"
require_text governance/policies/approvals.md "expanding access to sensitive information;"
require_text governance/policies/approvals.md "disclosing sensitive information externally;"
require_text governance/policies/approvals.md "materially changing an approved goal, architecture, or policy."
require_text governance/policies/approvals.md "## Approval Request"
require_text governance/policies/approvals.md "State the proposed action, reason, expected effect, material risks, and meaningful alternatives."
require_text governance/policies/approvals.md "Preparation may continue when it is reversible, but the controlled action remains paused until approval arrives."
require_text governance/policies/information.md "# Information Policy"
require_text governance/policies/information.md "General information may be shared with relevant specialists working on the task."
require_text governance/policies/information.md "Internal information may be shared only with relevant specialists assigned to the work."
require_text governance/policies/information.md "Sensitive information includes financial, health, identity, customer, or commercially confidential material and must be isolated by default."
require_text governance/policies/information.md "Restricted information includes credentials, secrets, or high-risk legal or security material and is never part of ordinary agent context."
require_text governance/policies/information.md "## Minimum Necessary"
require_text governance/policies/information.md "Classify information based on both content and context."
require_text governance/policies/information.md "Project membership and labels do not grant authorization."
require_text governance/policies/information.md "Remove unrelated information, redact sensitive details when possible, and provide only what is needed."
require_text governance/policies/information.md "## Source Boundaries"
require_text governance/policies/information.md "Read from and write to the designated source system."
require_text governance/policies/information.md "Link instead of copying complete content across Jira, GitHub, Notion, or this repository."
require_text governance/policies/information.md "## Escalation"
require_text governance/policies/information.md "Owner approval is required before expanding access to sensitive information or disclosing it externally."
require_text governance/policies/information.md "Restricted information is never eligible for ordinary delegation."
require_text governance/policies/information.md "ordinary agent context"
require_text governance/policies/memory.md "# Memory Policy"
require_text governance/policies/memory.md "## Operational Records"
require_text governance/policies/memory.md "Operational records such as task state, logs, artifact links, and verification notes may be recorded automatically in Jira or the owning system."
require_text governance/policies/memory.md "## Owner Confirmation Required"
require_text governance/policies/memory.md "long-term preferences"
require_text governance/policies/memory.md "identity or profile details"
require_text governance/policies/memory.md "important decisions"
require_text governance/policies/memory.md "stable facts"
require_text governance/policies/memory.md "## Exclusions"
require_text governance/policies/memory.md "guesses"
require_text governance/policies/memory.md "unverified conclusions"
require_text governance/policies/memory.md "temporary details"
require_text governance/policies/memory.md "not durable"
require_text governance/policies/memory.md "## Corrections"
require_text governance/policies/memory.md "When a memory is corrected, update the record and retain rationale only when useful."

for capability in \
  research-analysis \
  writing-communication \
  product-engineering \
  operations-automation \
  finance-risk
do
  file="capabilities/$capability.md"
  require_file "$file"
  require_text "$file" "## Use When"
  require_text "$file" "## Responsibilities"
  require_text "$file" "## Inputs"
  require_text "$file" "## Output Contract"
  require_text "$file" "## Verification"
  require_text "$file" "## Escalate When"
done

require_text capabilities/research-analysis.md "primary or official sources"
require_text capabilities/research-analysis.md "evidence links"
require_text capabilities/research-analysis.md "controlled action"

require_text capabilities/writing-communication.md "designated source system"
require_text capabilities/writing-communication.md "GitHub"
require_text capabilities/writing-communication.md "Notion"
require_text capabilities/writing-communication.md "external sending or commitment"

require_text capabilities/product-engineering.md "relevant Jira issue when the work is tracked or project-scoped"
require_text capabilities/product-engineering.md "targeted tests"
require_text capabilities/product-engineering.md "implementation alone"
require_text capabilities/product-engineering.md "production"
require_text capabilities/product-engineering.md "security"

require_text capabilities/operations-automation.md "system of record"
require_text capabilities/operations-automation.md "dry runs"
require_text capabilities/operations-automation.md "reversible"
require_text capabilities/operations-automation.md "destructive operations"
require_text capabilities/operations-automation.md "sensitive information"

require_text capabilities/finance-risk.md "not professional advice"
require_text capabilities/finance-risk.md "authoritative sources"
require_text capabilities/finance-risk.md "current rules"
require_text capabilities/finance-risk.md "licensed professional"

require_file skills/direct-capability-routing/SKILL.md
require_text skills/direct-capability-routing/SKILL.md "name: direct-capability-routing"
require_text skills/direct-capability-routing/SKILL.md "## Routing Workflow"
require_text skills/direct-capability-routing/SKILL.md "Jira"
require_text skills/direct-capability-routing/SKILL.md "Temporary Specialist"
require_text skills/direct-capability-routing/SKILL.md "minimum necessary"
require_text skills/direct-capability-routing/SKILL.md "When the task involves Yoshi governance, capability contracts, skills, or tool rules, read the authoritative files in this repository."
require_text skills/direct-capability-routing/SKILL.md "Update Jira for tracked work."
require_text skills/direct-capability-routing/SKILL.md "Store technical artifacts in GitHub."
require_text skills/direct-capability-routing/SKILL.md "Store non-technical documentation and knowledge in Notion."
require_text skills/direct-capability-routing/SKILL.md "Store Yoshi governance, capability contracts, skills, and tool rules in this repository."
require_text skills/direct-capability-routing/SKILL.md "Use the designated source system for other artifacts."
require_text skills/direct-capability-routing/SKILL.md "Owner approval is required before expanding access to sensitive information."
require_text skills/direct-capability-routing/SKILL.md "Restricted information is never part of ordinary agent context or ordinary delegation."
require_text skills/direct-capability-routing/SKILL.md "Dissolve it after the task."
require_text skills/direct-capability-routing/SKILL.md "Promote only a proven reusable method into a skill."
require_text skills/direct-capability-routing/SKILL.md "Yoshi remains accountable for integration, policy compliance, and the final result."
require_text skills/direct-capability-routing/SKILL.md "report the precise blocker or approval needed"
reject_text skills/direct-capability-routing/SKILL.md "Personal Office"
reject_text skills/direct-capability-routing/SKILL.md "Company Office"

require_file tests/acceptance-scenarios.md
require_text tests/acceptance-scenarios.md "## Scenario 1: Immediate Request"
require_text tests/acceptance-scenarios.md "## Scenario 9: Durable Memory"

if rg -ni --glob '!tests/validate-v1.sh' 'personal office|company office' \
  AGENTS.md README.md governance capabilities skills tests
then
  printf 'legacy office routing found\n' >&2
  exit 1
fi

printf 'V1 contract checks passed.\n'
