# Quality strategy
Proposed research-specific goals for owner review. CI enforces commit hygiene, pull request titles, action pins, file size and secret scanning (`tools/check.sh`, `.github/workflows/ci.yml`); checks for code, dependencies and evaluations are gaps until the first experiment brings code (#2). No fabricated performance targets.
| ID | Scenario and measure | Acceptance / check |
|---|---|---|
| Q1 Security, privacy, licensing | dependencies, secrets, model/data provenance | zero committed secrets or unauthorized data; no unresolved high/critical findings without owner-approved documented exception; scan and license review |
| Q2 Reproducibility | rerun experiment with recorded environment, model revision, configuration, dataset and procedure | all required metadata present; rerun and explain variance; review |
| Q3 Model quality | held-out task evaluation, validity, robustness | task-specific metric and threshold agreed before evaluation; smoke/full eval; avoid leakage |
| Q4 Performance/resource efficiency | time to first token, tokens/s, latency, peak memory, cost per task where measurable | establish empirical baseline before target; record workload and measurement method |
| Q5 Architecture/operability | replace runtime/model, diagnose failure, recover | explicit interfaces when justified; test and walkthrough; thresholds defined when operational scenario exists |
Record missing checks and reasons in PRs. Quality goals: none or IDs checked. No production-readiness claim from local experiments alone.
