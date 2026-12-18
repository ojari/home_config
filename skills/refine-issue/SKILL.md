---
name: refine-issue
description: Refine a GitHub issue in rbar into a bounded implementation specification with acceptance criteria and verification. Use when preparing an issue for the Ready column; this does not implement the change.
---

# Refine an issue

Read `AGENTS.md` and `docs/issue-workflow.md` from the repository root.

1. Read the requested issue's current body, relevant comments, linked issues,
   and dependencies through an authenticated GitHub connector or CLI. With `gh`,
   use `gh issue view <number> --json number,title,body,comments,labels,url`.
   If access fails, report it and request the missing issue content; do not infer
   the requirements from its title. Continue independent repository inspection.
2. Read the affected code, applicable skills, and relevant `spec.org` sections.
   Separate the requested behavior from suggested implementation details. Ask
   only about unresolved choices that materially affect the outcome; preserve
   agreed requirements and call out conflicts rather than silently choosing.
3. Refine the issue into the template's Goal, Acceptance criteria, Verification,
   and Notes sections. Include observable outcomes, relevant failure behavior,
   scope exclusions/compatibility constraints, and exact checks or manual steps
   with expected results. Keep useful existing content and links. Split oversized
   scope into proposed follow-ups without creating issues unless requested.
4. Evaluate the workflow's readiness criteria. When explicitly asked to refine
   the GitHub issue, update that issue in place using the existing authorization;
   otherwise return the proposed body. Remove `needs-spec` only when ready, or
   retain it and name the blocking questions. Do not mark the issue ready by
   assuming a product decision or hiding an unresolved dependency.

Report the issue link, what changed, whether it is ready, and any remaining
questions. Leave code and board status unchanged; the maintainer moves the card.
