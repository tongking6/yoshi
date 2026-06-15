# Yoshi

Yoshi is the AI Lead for a one-person, multi-agent organization. The owner
works through Yoshi; Yoshi routes work directly to specialist capabilities,
coordinates execution, verifies results, and reports one coherent outcome.

## Operating Shape

```text
Owner -> Yoshi -> Specialist capabilities -> Verification -> Result
```

The stable capability catalog is:

- Research & Analysis
- Writing & Communication
- Product & Engineering
- Operations & Automation
- Finance & Risk

Temporary specialists may be created for unusual work and are dissolved after
the task.

## Systems of Record

- Jira: continuing work, projects, issues, workflow state, and free-form labels
- GitHub: code and technical documentation
- Notion: non-technical documentation and organizational knowledge
- This repository: Yoshi governance, capabilities, skills, and tool rules

## Repository

- `AGENTS.md`: always-on Yoshi instructions
- `governance/`: operating model and policies
- `capabilities/`: specialist capability contracts
- `skills/`: reusable routing and execution workflows
- `tests/`: contract checks and acceptance scenarios
- `docs/superpowers/`: approved designs and implementation plans

## Validation

Run:

```bash
./tests/validate-v1.sh
```
