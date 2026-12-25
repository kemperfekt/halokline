# Research plan

- **Status:** Initial plan; revised iteratively
- **Date:** 2026-12-26

## Research question

Which combination of model, knowledge access, adaptation and deployment produces a trustworthy and useful AI Regulatory Check under explicit quality, cost, security and operational constraints? What transfers to other business problems?

## Method

Use CRISP-DM as an iterative frame: business understanding, data understanding, preparation, modeling, evaluation and deployment. These are recurring concerns, not sequential gates or weekly sprints. At each increment identify the current constraint, select the smallest meaningful experiment or product slice, record evidence, assess learning and re-prioritize GitHub issues. Keep one primary work item in progress. Research evidence may invalidate the plan.

## Initial ordered backlog themes

| Priority | Investigation / outcome | Learning |
| --- | --- | --- |
| 1 | Define one representative IT scenario, intended user output and independent evaluation rubric; verify source availability and rights. | Problem framing; LLM mental model; ground truth and evaluation. |
| 2 | Run the same case through a simple model-only reference and compare outputs with the verified rubric. | Tokens, attention, inference, context, sampling, API and measurement. |
| 3 | Add authoritative texts: full context vs retrieval with citations and abstention. Deliver a small dialogue. | Embeddings, chunking, vector search, retrieval evaluation, generation and prompt injection. |
| 4 | Run comparable open-weight models on demand in the cloud. | Quantization, GPU memory, model serving, IaC, provisioning/teardown, storage, monitoring and costs. |
| 5 | Test adaptation on a narrow measurable task if rights and sufficient examples exist. | Training vs inference, supervised examples, LoRA/QLoRA, train/validation/test splits and overfitting. |
| 6 | Evaluate technical checks and a limited user-facing release if warranted. | Policy as code, security, integration, lifecycle and legal governance. |

These are candidate experiments, not mandated implementations or a fixed sequence. Local M1 execution is optional for cheap development; independent cloud operation is a required competence exercise. DSPy is a candidate for later systematic optimization if evaluation maturity and the bottleneck justify it. No paid resources without a specific approved budget.

## Evaluation contract

Before each run freeze the source snapshot (authority, version, effective date, scope, license), case set, rubric, baseline, acceptance thresholds, model identifier and settings. Record retrieval and prompt variants, code revision, seed where supported, repetitions as justified, latency and resource/cost units. Compare like with like; change one factor when feasible. Maintain development and held-out cases with leakage controls; keep restricted data outside public Git.

Report question completeness, unsupported/wrong claims, citation correctness (actual passage, applicability and interpretation), useful uncertainty, latency and cost; technical checks also need fault detection and false-alarm tests. A second model may assist review but is not independent legal ground truth. Obtain subject-matter review for consequential interpretations and legal review before public release; do not publish unsupported conclusions. Assess user demand separately through exploratory IT-leader feedback. Record negative results, uncertainty and reproducibility limits.

## Evidence and decisions

Issues hold experiment questions, acceptance criteria, bounded implementation tasks, evidence links and next constraints. Version only sanitized reproducible artifacts; never commit private cases, credentials or sensitive outputs. Publish concise results with methods, limitations and a repository revision. Earlier repository experiments remain historical leads and are not validated results for this project. Changes that are hard to reverse require an ADR. The product release is gated by [quality goals](../development/quality.md), legal review and a separate owner decision.
