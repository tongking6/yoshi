# Scheduler Jobs

This directory stores reusable prompts for Codex automation jobs.

Each Markdown file is intended to be copied into a Codex automation prompt.
Configure cadence, workspace, model, and delivery in Codex automation itself.

## Common Rules

- Read-only research and context gathering do not require owner approval.
- Writing the generated brief to a Markdown file does not require owner approval.
- Any action that sends external communications, changes third-party systems,
  changes permissions, spends money, publishes, deploys, deletes data, or has
  other external side effects requires owner approval.
- Brief-producing jobs should include the run date, source freshness, and
  uncertainty level in their output.

## Jobs

- `daily-task-brief.md`: summarize today's task list, priorities, blockers, and recommended next actions.
- `daily-industry-brief.md`: summarize important industry updates for a configurable set of focus areas.
- `weekly-industry-review.md`: synthesize weekly industry movement into trends, risks, and suggested actions.
- `weekly-yoshi-ops-review.md`: review Yoshi's recurring jobs, tracked work, unresolved approvals, and operational risks.
