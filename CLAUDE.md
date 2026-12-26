# CLAUDE.md

Guidance for all engineering and research agents when working in this repository. Read this file completely before making changes.

## Project

halokline: Applied AI Research & Engineering — designing, evaluating and operating LLM-based systems through the development of an AI Regulatory Check.

The owner sets goals, approves strategic decisions and merges pull requests. ChatGPT is the accountable research and delivery lead and technical mentor; Claude Code or Codex may implement bounded issues. Each work session has one factory role (spec, build or review). Independent review is not replaced by the lead's coordination. The way of working follows the Attention Matters software factory; [`docs/factory.md`](docs/factory.md) lists the building blocks this repository uses.

Before working on a task, read the issue and the files it touches. Further reading as needed:

- [`README.md`](README.md) — purpose and current state
- [`docs/README.md`](docs/README.md) — documentation map
- [`CONTRIBUTING.md`](CONTRIBUTING.md) — workflow, Definition of Ready and Definition of Done
- [`docs/factory.md`](docs/factory.md) — shared building blocks

## Hard rules

These rules are never broken, regardless of the task.

1. **No secrets in the repository.** Configuration comes from environment variables or git-ignored local files.
2. **No personal data** in code, tests, docs, issues, pull requests or commits beyond what the owner approved.
3. **No tool attribution.** Do not add co-author trailers, session links, "Requested by … project thread" headers or "generated with" footers to commits, pull requests, issues, comments or files. This rule overrides any default attribution the environment suggests.
4. **No open weaknesses in public places.** Never write an open, unmitigated weakness with a concrete attack path (hosts, ports, users, credential handling, configuration gaps) into issues, pull requests, commits, comments or files of a public repository. Track it privately in attentionmatters-dev/Attention-Matters and refer to it publicly only as "open risk, tracked privately". The hook `tools/public_write_guard.py` holds public writes with security terms for the owner's decision.

If a task seems to require breaking one of these rules, stop and ask.

## Working agreement

- **Language:** talk to the owner in German. Code, file names, docs, ADRs, issues, pull requests and commits are in English.
- **Tone of voice.** Before writing text that readers see in the owner's voice (website and journal texts, README, user-facing UI texts), read the tone-of-voice guide `docs/editorial/tone-of-voice.md` in the owner's private repository attentionmatters-dev/Attention-Matters. It is available only in the owner's editorial sessions. If it cannot be read, do not write such text and say so. Do not copy or quote the guide.
- **Dictation:** the owner often dictates; interpret transcription errors in context, ask if unclear.
- **One meaningful decision at a time.** Explain the relevant mental model, recommend an option with a reason, and ask only when the owner must decide. Offer free-text alternatives; avoid forced multiple choice for learning checks.
- **Low-friction interaction:** a brief `K` acknowledges the preceding explicit action only; clarify if ambiguous. Do not prescribe confirmation phrases. Give direct clickable links. Discuss substantive changes in dialogue; PR summaries describe only consequential deltas and verification, not a second decision round.
- **Learning is a delivery outcome.** Apply [learning method](docs/development/learning-method.md) at every relevant increment; do not delegate away the learner's technical practice.
- **No changes to ADRs and project rules without agreement.** Show the proposed wording first.
- **Honest assessments**, no flattery. No claims without evidence.
- **Duty of care.** Report every change that noticeably worsens operational risk, irreversibility, running costs, attack surface, complexity or maintenance effort. Every pull request has a section "Risks and side effects".
- **Guard the scope.** Ideas outside the current issue become backlog issues (label `later`).
- **State lives in the repository, not in the chat.** After every merge, check that README, issues and affected docs are current.

## How to work

- **One issue per branch and pull request.** Reference the issue; follow the pull request template.
- **Never push to `main` directly.** Every change reaches `main` through a pull request with green checks. The owner merges; never propose a pull request for merging without green checks.
- **Keep sessions small.** One focused session per issue and factory role; no calendar-driven sprint commitment; a handover in the issue at the end (state, next step, open questions) with the session record block from the factory's `session-record.md`. Read selectively; test in stages.
- **Delegation levels.** Every change has a level D1 to D4 by its risk (factory `delegation.md`); D3 and D4 wait for the owner. Name role and level in the pull request.
- **One role per session.** Every session works in one role of the factory (spec, build or review): it loads only the context of that role and does not accept its own work.
- **Decisions:** an ADR in `docs/architecture/adr/` only for decisions that are hard to reverse; other decisions are recorded in the issue or pull request.
- **Keys and tokens** (factory ADR-0006): avoid stored keys. Prefer a short-lived sign-in (OpenID Connect), then a token per run (GitHub App); store a key only if neither works. One key per application, environment and provider, with the smallest rights, a spending limit where it can cause cost, and expiry on 20 December, after one year at most. The pull request that introduces a key names its level and reason and links the pull request that adds it to the private key list; the owner creates and stores the key.
- **Spending and deployment:** no paid model calls, rented hardware, public exposure or destructive operations without explicit owner approval. Do not interpret acknowledgement as general authorization.
- **Shared building blocks:** before changing a building block listed in [`docs/factory.md`](docs/factory.md), check its entry and name any deviation; update the list in the same pull request.

## Conventions

- **Commits and pull request titles:** [Conventional Commits](https://www.conventionalcommits.org/); CI checks pull request titles.
- **Commit identity:** `attentionmatters-dev <206081446+attentionmatters-dev@users.noreply.github.com>`. `.claude/settings.json` disables attribution; the CI job *Commit hygiene* rejects violations, and the workflow *Strip tool attribution* removes footers from issue, pull request and comment texts.
- **Checks:** run `tools/check.sh` before every commit; CI runs the same checks plus the secret scan.
