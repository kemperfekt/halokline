# Quality goals

- **Status:** Initial gates; experiment-specific numeric thresholds set before runs
- **Date:** 2026-12-26

| ID | Goal | Scenario | Measure and threshold | Check |
|---|---|---|---|---|
| Q1 | Grounded and applicable answers | Dialogue generates questions | Measure omissions, false claims, valid citations and uncertainty; agree thresholds before held-out evaluation; no unresolved critical misleading findings for release. | Versioned rubric, independent source review |
| Q2 | Reproducible experiments | Compare methods/models | Every reported run has code, source, settings, test version and cost/latency metadata; limitations stated. | Experiment evidence review |
| Q3 | Safe and private by design | Untrusted input, retrieval and model output | No secrets or unauthorized personal data in Git; no unresolved critical risks; no autonomous execution. | Secret scan, threat review and adversarial tests |
| Q4 | Cost and performance | Managed or self-hosted inference | Measure quality-adjusted latency and cost per case, including idle/storage charges; explicit budget before spend. | Run measurements and teardown verification |
| Q5 | Maintainability | Change or replace a model | Green factory checks, relevant automated tests, documented boundaries; evaluation required for model/prompt/source changes once baseline exists. | CI and evaluation gate |
| Q6 | Responsible publication | Public dialogue or checks | Legal/expert review and owner release decision; independently tested checks, documented limitations and abuse limits. | Release checklist |
