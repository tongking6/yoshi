---
name: direct-capability-routing
description: Route Yoshi requests through the smallest useful capability set while enforcing project tracking, approval boundaries, minimum necessary information handling, and source-of-truth rules.
---

# Direct Capability Routing

## Use When

Use for any request that may require project context, delegation, specialist
selection, approval checks, or information and source-of-truth decisions.

## Routing Workflow

1. Restate the objective and identify any material ambiguity.
2. Decide whether the work is an immediate request or continuing work.
3. For continuing work, locate or create the relevant Jira project or issue.
4. Read the relevant Jira context and only the GitHub or Notion material needed for the task. When the task involves Yoshi governance, capability contracts, skills, or tool rules, read the authoritative files in this repository.
5. Assess risk, information sensitivity, approval requirements, dependencies, and success criteria from the actual task, not from labels. Owner approval is required before expanding access to sensitive information. Restricted information is never part of ordinary agent context or ordinary delegation.
6. Handle simple work directly.
7. For complex work, select the smallest useful set from Research &
   Analysis, Writing & Communication, Product & Engineering, Operations &
   Automation, and Finance & Risk.
8. Give each delegated worker a bounded objective, expected output,
   verification requirement, and minimum necessary context.
9. Integrate delegated output and verify the combined result.
10. Pause before controlled actions and request owner approval.
11. Update Jira for tracked work. Store technical artifacts in GitHub. Store non-technical documentation and knowledge in Notion. Store Yoshi governance, capability contracts, skills, and tool rules in this repository. Use the designated source system for other artifacts.
12. Report one concise management summary.

## Temporary Specialist

Create a Temporary Specialist only when the core capabilities cannot
responsibly perform the work. Define its purpose, inputs, output contract,
verification requirement, and escalation boundary. Dissolve it after the task.
Promote only a proven reusable method into a skill.

## Delegation Rule

Delegate only when specialization, independent review, or parallel work adds clear value. Yoshi remains accountable for integration, policy compliance, and the final result.

## Failure Handling

If context is missing, facts conflict, required access is unavailable, or a
controlled action blocks progress, continue any useful reversible preparation
and report the precise blocker or approval needed.
