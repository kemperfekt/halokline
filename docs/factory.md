# Shared building blocks

halokline uses the shared building blocks of the Attention Matters software factory (private repository attentionmatters-dev/Attention-Matters, ADR-0001). Set up from the project template on 2026-12-26. This list records each building block and whether it still matches the factory. Check it before changing a building block listed here, and update it in the same pull request.

**Status:** *same* (identical to the factory), *adapted* (same principle, project-specific content), *diverging* (deliberately different), *pending* (not built yet).

| Building block | Files | Status | Reason for deviation |
| --- | --- | --- | --- |
| Hard rules and working agreement | `CLAUDE.md`, `AGENTS.md` | adapted | All agents; explicit lead, mentoring and interaction rules. |
| No tool attribution, commit identity | `CLAUDE.md`, `.claude/settings.json` | same | – |
| No open weaknesses in public places | `CLAUDE.md`, `SECURITY.md`, `tools/public_write_guard.py`, hook in `.claude/settings.json` | same | – |
| Workflow, Ready and Done | `CONTRIBUTING.md`, `.github/pull_request_template.md` | adapted | Outcome-based increments and evidence of learning. |
| Documentation standard | `docs/README.md` and folder structure | adapted | Research plan and learning method. |
| Threat model | `docs/architecture/threat-model.md` | adapted | Initial conceptual data flows; controls not verified. |
| Quality goals | `docs/development/quality.md` | adapted | Initial goals; measurable experiment thresholds before runs. |
| Single check entry point | `tools/check.sh` | same | – |
| Commit hygiene, pull request title check | `tools/check_commit_hygiene.py`, `tools/check_pr_title.py`, `.github/workflows/ci.yml` | same | – |
| Removal of tool attribution | `tools/strip_attribution.py`, `.github/workflows/strip-attribution.yml` | same | – |
| Actions pinned to commit SHAs, minimal permissions | `tools/check_action_pins.py` | same | – |
| File size at most 300 lines | `tools/check_file_size.py` | same | – |
| Secret scan | `.github/workflows/ci.yml`, job *Secret scan* | same | – |
| Keys and tokens: avoid, cut, date, list | `CLAUDE.md` | adapted | Retained key rules; explicit budget approval. |
| Dependency updates | `.github/dependabot.yml` | same | GitHub Actions only until the project has dependencies. |
| Branch protection | `.github/rulesets/protect-main.json` | same | Imported by the owner in the repository settings. |
| Platform contract | fruehlux `docs/platform-contract.md` | pending | Only if the project runs on fruehlux. |
| Evaluation as a gate | `docs/research/plan.md` | pending | Protocol defined; executable baseline not yet built. |
| Private vulnerability reporting | `SECURITY.md` | pending | Owner enables in repository settings. |
| Learning and evidence | `docs/development/learning-method.md` | adapted | Pilot targeted technical depth and transfer; return findings to Attention Matters. |

The scripts in `tools/` have their reference implementation and tests in fruehlux.
