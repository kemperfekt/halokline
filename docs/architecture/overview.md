# Architecture overview

- **Status:** Concept, no deployment
- **Date:** 2026-12-26

## System boundary

A user provides a synthetic or general description of an AI setup. The dialogue obtains relevant facts, selects relevant regulatory material, creates a structured list of questions with supporting passages and uncertainty, and optionally offers reviewed local checks. The user retains control of decisions and execution.

```mermaid
flowchart LR
  U[IT leader] --> A[Dialogue and case context]
  A --> M[Model interface]
  A --> K[Versioned authoritative sources]
  K --> A
  M --> A
  A --> R[Questions, sources and uncertainty]
  R --> U
  R --> C[Optional reviewed checks]
  C --> T[User-controlled test system]
  E[Evaluation cases and rubric] --> A
```

These are conceptual responsibilities, not selected technologies. The model interface should permit equivalent experiments using managed and independently hosted models. Source and evaluation versions are kept distinct from model weights. A vector store is a candidate only after measuring retrieval against full-context baselines; persistent artifacts are separate from disposable compute. A cloud architecture decision will include IaC, identity, network boundary, cost limits, storage, observability and safe teardown. No public deployment or external data transfer has been approved.
