---
name: issue-to-pr
description: Implement a ready GitHub issue in rbar, verify its acceptance criteria, and prepare or publish a linked draft pull request. Use for issue-based implementation and resuming its existing branch or PR.
---

# Implement an issue through a PR

Read `AGENTS.md` and `docs/issue-workflow.md` from the repository root. Honor the
requested endpoint: an explicit request to implement an issue and open a PR
includes committing the task changes, pushing its branch, and creating/updating
the draft PR. A local-only request ends with the local diff and proposed PR text.
Do not merge or close the issue as part of implementation.

## Establish the change

- Read the issue body, relevant comments, linked dependencies, and any existing
  PR through an authenticated connector or CLI. With `gh`, start with
  `gh issue view <number> --json number,title,body,comments,labels,url`.
  Use the readiness criteria in the workflow; if blocking requirements are
  missing, identify them and refine before implementation. Missing GitHub access
  is a reported limitation, not permission to invent requirements.
- Check the working tree, current branch, remote default branch, and existing
  issue branches/PRs. Reuse matching work instead of creating duplicates. A useful
  search is `gh pr list --state open --search '<issue URL> in:body'`; also check
  branch names because an existing PR may reference only the issue number.
- Preserve unrelated edits. Use `codex/issue-<number>-<slug>` for new work from
  the remote default branch, using an isolated worktree if needed. Do not move
  unrelated dirty work, reset the user's branch, or force-push to resume work.
- Read affected code, applicable Rust/GTK skills, and relevant `spec.org`
  sections. Resolve conflicts with the issue explicitly. For a larger change,
  keep a concise implementation plan in the PR description or final handoff.

## Implement and verify

- Implement the issue's acceptance criteria within its scope. Add regression
  coverage when behavior needs it and update affected shared documentation.
- Run the issue's verification and the applicable commands in `AGENTS.md`.
  Review the final diff against every acceptance criterion and the applicable
  Rust/GTK guidance, then fix findings within scope.
- Record commands and actual outcomes, including pre-existing failures and
  blocked/skipped checks. Verify GTK interactions and layer-shell behavior in a
  suitable session when required; do not substitute a build for a manual check.
  If a required check cannot run, preserve progress and identify what remains.

## Deliver

- For an authorized PR request, commit only the task files and push the task
  branch normally. Create or update one draft PR using
  `.github/pull_request_template.md`. Include acceptance evidence, check results,
  and remaining manual verification. Use `Closes #<number>` only for a PR to the
  default branch; use `Refs #<number>` for another base.
- With `gh`, write the PR body to a temporary file and pass `--body-file` to
  `gh pr create --draft` or `gh pr edit`; preserve real newlines. Keep issue text
  out of executable shell interpolation. On reruns, read and update the existing
  PR rather than overwriting reviewer notes or creating another PR.
- If publication fails, report the cause and preserve the local branch and PR
  text. A draft can record blocked verification; do not claim readiness until
  the required checks and acceptance verification are complete.

Report the PR link (or local branch), changes, verification, and blockers. Suggest
the appropriate board status; the maintainer moves the issue and reviews/merges.
