# Contributing

How work flows from an idea to a merged change. It applies to human and AI-assisted contributions alike and follows the delivery process of the Attention Matters software factory.

## Workflow

1. **Issue:** work starts as a GitHub issue: a story, an enabler or a bug.
2. **Ready:** an issue is picked up only when it meets the Definition of Ready.
3. **Branch:** a short-lived branch from `main`, e.g. `feat/12-short-description`.
4. **Pull request:** references the issue and completes the pull request template.
5. **Merge:** squash merge once CI is green and the Definition of Done is met. The owner merges.

Work iteratively against the nearest product or competence constraint, without fixed weekly sprints. The [research plan](docs/research/plan.md) and [learning method](docs/development/learning-method.md) guide prioritization. The owner is not asked to re-read agreed content in a PR; identify only material deltas and verification. Each issue records the next step and evidence.

## Definition of Ready

- [ ] Purpose clear (story: *so that …*; enabler: what it serves).
- [ ] Acceptance criteria are testable.
- [ ] Small enough for one pull request: at most one new module and about 300 lines of production code.
- [ ] Dependencies known; open questions that would change the solution answered.
- [ ] No real personal data needed for implementation or tests.

## Definition of Done

- [ ] Acceptance criteria met.
- [ ] Tests cover the change and pass in CI.
- [ ] Changes to prompts, knowledge or model pass the evaluation (where the project has one).
- [ ] Decisions that are hard to reverse are recorded as an ADR.
- [ ] Threat model checked: `Threat model: unchanged | updated`.
- [ ] README and affected docs updated.
- [ ] For research changes: method, evidence and limitations recorded; applicable learning checkpoint and next constraint identified.

## Commit identity and hygiene

```
git config user.name  "attentionmatters-dev"
git config user.email "206081446+attentionmatters-dev@users.noreply.github.com"
```

Commits and pull requests contain no tool attribution. Run `tools/check.sh` before pushing; it runs the same checks as CI.
