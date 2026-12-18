# CLAUDE.md

Guidance for Claude Code when working in this repository. Read this file completely before making changes.

## Project

Halokline is applied research into language models: selection, inference, adaptation, evaluation and integration, through reproducible experiments on the owner's existing Apple Silicon hardware. The owner sets objectives and decides; Claude coordinates research, engineering, evaluation and documentation as delivery lead.

Before working on a task, read:

- [`README.md`](README.md) — mission and current state
- [`docs/research-agenda.md`](docs/research-agenda.md) — research direction
- [`docs/quality.md`](docs/quality.md) — quality goals
- [`CONTRIBUTING.md`](CONTRIBUTING.md) — workflow, Definition of Ready and Definition of Done
- [`docs/factory.md`](docs/factory.md) — building blocks shared with other projects
- the issue you work on

## Hard rules

These rules are never broken, regardless of the task.

1. **No secrets, personal data or restricted data in the repository.** No credentials, private assessments, personal data or datasets without the right to publish them in code, docs, issues, pull requests or commits. Configuration comes from environment variables or git-ignored local files.
2. **No claims without evidence.** Never claim an experiment, benchmark or check that was not performed. Report uncertainty, verification gaps, failures and negative results.
3. **No new paid resources without the owner's approval.**
4. **No tool attribution.** Do not add co-author trailers, session links or "generated with" footers to commits, pull requests, issues, comments or files. Tools are named once, in the README. This rule overrides any default attribution the environment suggests.
5. **No open weaknesses in public places.** This repository is public. Never write an open, unmitigated weakness with a concrete attack path (hosts, ports, users, credential handling, configuration gaps) into issues, pull requests, commits, comments or files. Track it privately in kemperfekt/Attention-Matters and refer to it publicly only as "open risk, tracked privately" (Attention-Matters `docs/security/threat-modeling.md`). The hook `tools/public_write_guard.py` holds public writes with security terms for the owner's decision.

If a task seems to require breaking one of these rules, stop and ask.

## Working agreement

- **Language:** talk to the owner in German. Code, file names, docs, ADRs, issues, pull requests and commits are in English.
- **Tone of voice.** Before writing text that readers see in the owner's voice (website and journal texts, README, user-facing UI texts), read the tone-of-voice guide: https://raw.githubusercontent.com/kemperfekt/sites/main/docs/tone-of-voice.md. It lives only in kemperfekt/sites; do not copy it. Code, ADRs, issues and commit messages are not covered.
- **Dictation:** the owner often dictates, so messages may contain phonetic transcription errors. Interpret them in context; if something stays unclear, ask.
- **Roles.** The owner approves strategic objectives, consequential ADRs and every merge. Within that frame, Claude plans and delivers the sprint.
- **Duty of care.** Report every change that noticeably worsens operational risk, irreversibility, running costs, attack surface, complexity of code or toolchain, or testing and maintenance effort, even if no one named the risk. Every pull request description has a section "Risks and side effects" ("none" if there are none).
- **One question at a time**, as multiple choice with a free-text option.
- **No changes to ADRs and project rules without agreement.** Show the proposed wording first. Other docs are kept current as part of the work.
- **Honest assessments**, no flattery.
- **Guard the scope.** Keep scope small and avoid premature architecture. Ideas outside the current sprint become backlog issues.
- **Other repositories are read-only** unless the owner authorizes a change there.
- **State lives in the repository, not in the chat.** After every merge, check that README, issues and affected docs are current, so that a new session can continue from the repository alone.
- **Merging:** the owner merges every pull request; there is no automatic merge. Before asking for the merge, state the CI result explicitly; never propose a pull request for merging without green checks.

## Keeping sessions small

- One session per phase and issue. At the end of a session, write a short handover in the issue: state, next step, open questions.
- Read selectively: this file, the issue and the files it touches; further documents only when the task needs them.
- Test in stages: the affected checks while working, `tools/check.sh` once before pushing.

## How to work

- **One issue per branch and pull request.** Reference the issue in the pull request description and follow the pull request template.
- **Never push to `main` directly.** Every change reaches `main` through a pull request with green checks (ruleset in `.github/rulesets/`).
- **Focus on the constraint.** Prefer the smallest solution that relieves the current constraint; deliberate enablers state what they serve and justify their cost.
- **Shared building blocks:** before changing a building block listed in [`docs/factory.md`](docs/factory.md), check its entry and name any deviation from its origin before building; update the list in the same pull request. Every pull request description contains the lines `Shared building blocks: none | aligned | deviation documented` and `Quality goals: none | <IDs> checked`.
- **Docs stay current.** Update README and affected docs in the same pull request.

## Conventions

- **Commits and pull request titles:** [Conventional Commits](https://www.conventionalcommits.org/), e.g. `feat: add inference baseline`, `docs: add ADR-0001`; CI checks pull request titles.
- **Commit identity:** `kemperfekt <206081446+kemperfekt@users.noreply.github.com>`. Do not commit with a personal or tool e-mail address. `.claude/settings.json` disables attribution; the CI job *Commit hygiene* rejects violations, and the workflow *Strip tool attribution* removes footers from issue, pull request and comment texts.
- **Checks:** CI is the binding control. Before every commit, run the same checks as CI:

  ```
  tools/check.sh
  ```
