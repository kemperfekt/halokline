# Threat model

- **Purpose:** Threats, risks and mitigations following the Attention Matters STRIDE standard. Base model: none yet.
- **Status:** Draft; system not implemented
- **Date:** 2026-12-26

## 1. What are we working on?

An AI-supported regulatory dialogue with authoritative sources and possible reviewed local checks. Protect credentials, source integrity, evaluation integrity and any future user data. Initial experiments use synthetic cases only.

See the conceptual data flow in [architecture overview](overview.md).

| ID | Element | Type | Trust boundary |
| --- | --- | --- | --- |
| F1 | User input and dialogue | Data flow | User to application |
| F2 | Sources and model | Data flow | Application to knowledge/model providers |
| F3 | Optional checks | Artifact | Application to user-controlled system |

## 2. What can go wrong?

| ID | Element | STRIDE | Threat | Risk | Reason |
| --- | --- | --- | --- | --- | --- |
| T1 | F1, F2 | T, I | Untrusted input or source content influences output or data disclosure | To assess | Model output is probabilistic |
| T2 | F2 | T | Invalid or outdated source interpretation | To assess | Trust depends on source integrity and applicability |
| T3 | F1, F2 | D | Resource abuse or unbounded costs | To assess | External computation consumes resources |
| T4 | F3 | E, T | Unsafe generated technical checks | To assess | Executable artifacts have consequences |

Review OWASP Top 10 for LLM Applications alongside STRIDE. Concrete open weaknesses are tracked privately.

## 3. What are we doing about it?

| Threat | Decision | Mitigation | Evidence |
| --- | --- | --- | --- |
| T1 | mitigate | Synthetic inputs, data minimization, trust boundaries, adversarial evaluation | Planned |
| T2 | mitigate | Source provenance, citation verification and expert review | Planned |
| T3 | mitigate | Budget and resource limits, teardown and monitoring | Planned |
| T4 | avoid/mitigate | Never execute on user systems; reviewed checks and isolated test fixtures | Planned |

## 4. Did we do a good job?

- Last review: initial concept on 2026-12-26; no operational controls verified yet.
- Pull requests answer whether the threat model changes.
