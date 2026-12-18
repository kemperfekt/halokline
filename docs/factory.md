# Factory baseline
Source: [FrühLux factory](https://github.com/kemperfekt/fruehlux/blob/main/docs/factory.md), [ADR-0016](https://github.com/kemperfekt/fruehlux/blob/main/docs/architecture/adr/0016-quality-baseline-across-projects.md). Review upstream before changing shared blocks; record same/adapted/diverging status and changes in same PR.
| Block | Adoption | Implementation |
|---|---|---|
| Branch/PR, conventional commits, hygiene, ADRs, risk reporting | adapted: owner approves every merge | policy documented; enforcement pending |
| Single local/CI check, precommit, pinned tools/checksums, SHA-pinned actions, least privilege, no persisted checkout credentials | same | pending #2 |
| Secret/dependency scanning, grouped weekly Dependabot, high/critical vulnerability exceptions documented | same | pending #2 |
| Source file size 300 lines, reasoned exceptions, architecture boundaries | same when code exists | pending |
| Research DoR/DoD, evaluation smoke on model/prompt/data changes, full evaluation before accepting relevant outcomes | adapted | methodology and checks pending |
| Cost and operability thresholds | adapted to local research | baseline pending |
| IaC/GitOps | deferred until relevant | not applicable yet |
| Learning gate and teach-back | adapted, experimental | pilot #5 |
Use smallest solution addressing current constraint; deliberate enablers must justify their cost. Small sessions, handover in issues, staged checks and full check before push. No automatic merge. No claim that controls are active until verified. Connector commit identity and attribution hygiene require verification.
