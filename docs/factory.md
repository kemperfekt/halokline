# Shared building blocks

Halokline adopts the shared engineering baseline of [fruehlux](https://github.com/kemperfekt/fruehlux/blob/main/docs/factory.md) ([fruehlux ADR-0016](https://github.com/kemperfekt/fruehlux/blob/main/docs/architecture/adr/0016-quality-baseline-across-projects.md)). This list records where each building block comes from and whether it still matches its origin. Check it before changing a building block listed here, and update it in the same pull request.

**Status:** *same* (identical to the origin), *adapted* (same principle, project-specific content), *diverging* (deliberately different), *pending* (not built yet).

| Building block | Files | Origin | Status | Reason for deviation |
| --- | --- | --- | --- | --- |
| No tool attribution, commit identity | `CLAUDE.md` (rules), `.claude/settings.json` | Klarflux via fruehlux | same | – |
| Public write guard (no open weaknesses in public places) | `CLAUDE.md` (hard rule), `SECURITY.md`, `tools/public_write_guard.py`, `.claude/settings.json` (hook) | fruehlux | same | Tests stay in fruehlux. |
| Commit hygiene check | `tools/check_commit_hygiene.py` | fruehlux | same | Tests stay in fruehlux. |
| Removal of tool attribution | `tools/strip_attribution.py`, `.github/workflows/strip-attribution.yml` | fruehlux | same | Tests stay in fruehlux. |
| Commit hygiene CI job | `.github/workflows/ci.yml`, job *Commit hygiene* | sites (fruehlux form) | same | Push events check every branch, as in sites. |
| Pull request title check | `tools/check_pr_title.py`, CI job *Commit hygiene* | fruehlux | same | Tests stay in fruehlux. |
| Working agreement and hard rules | `CLAUDE.md` | fruehlux | adapted | Hard rules are research-specific (no claims without evidence, no paid resources, no restricted data); the owner merges every pull request; no ADR gate for every decision, only for consequential ones. |
| Keeping sessions small | `CLAUDE.md` | fruehlux | same | – |
| Workflow, Definition of Ready and Definition of Done | `CONTRIBUTING.md`, `.github/pull_request_template.md` | Klarflux via fruehlux | adapted | Research Ready and Done (hypothesis, evaluation method, recorded configuration and provenance, negative results kept), weekly sprints, learning review; the owner merges every pull request. |
| Single check entry point | `tools/check.sh` | fruehlux | adapted | Only action pins, file size and commit hygiene so far; code, dependency and evaluation checks join with the first code (#2). |
| Quality goals | `docs/quality.md`, `CONTRIBUTING.md`, pull request template | fruehlux ADR-0016 | adapted | Research-specific goals Q1 to Q5. |
| File-size check (300 lines) | `tools/check_file_size.py`, `tools/check.sh` | fruehlux | adapted | No exceptions yet. Tests stay in fruehlux. |
| Dependency updates | `.github/dependabot.yml` | fruehlux, ADR-0016 | adapted | GitHub Actions only until the repository has dependencies; no automatic merge. |
| Actions pinned to commit SHAs, minimal workflow permissions | `.github/workflows/*.yml`, `tools/check_action_pins.py`, `tools/check.sh` | fruehlux | same | Checkouts do not persist credentials. Tests stay in fruehlux. |
| Secret scan | `.github/workflows/ci.yml`, job *Secret scan* (gitleaks) | sites, DogBot | same | – |
| Branch protection ruleset | `.github/rulesets/protect-main.json`, `.github/rulesets/README.md` | sites | same | Required checks *Checks*, *Commit hygiene* and *Secret scan*. |
| Dependency scan, local hooks, pinned check tools | – | fruehlux | pending | No code or dependencies yet; added with the first experiment's code. |
| Evaluation smoke and full evaluation | – | DogBot, Klarflux | pending | Method follows the first research question (#3). |
| IaC and GitOps | – | fruehlux | pending | Not relevant for local research yet. |
| Learning gate and teach-back | `CONTRIBUTING.md` | Halokline | – | New, experimental; pilot #5. |

The scripts in `tools/` are copied from fruehlux unchanged except for `check_file_size.py` (exception list) and `check.sh`. Their tests live in fruehlux; a change there is copied here in the same way.
