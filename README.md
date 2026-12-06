# Azure Migration & Architecture Blueprints

![Azure](https://img.shields.io/badge/Azure-migration-0078D4?logo=microsoftazure) ![Docs](https://img.shields.io/badge/architecture-runbooks-6A5ACD)

A migration planning framework covering discovery, dependency mapping, migration strategy selection, wave planning, cutover, validation and rollback. This documents reusable methods and does not claim a completed customer migration.

## Migration lifecycle

```mermaid
flowchart TD
  DISC[Discover workloads] --> ASSESS[Assess dependencies and risks]
  ASSESS --> STRAT[Choose migration strategy]
  STRAT --> WAVE[Build migration waves]
  WAVE --> PRE[Pre-migration readiness]
  PRE --> CUT[Cutover window]
  CUT --> VALID[Technical and business validation]
  VALID -->|Pass| HYPER[Hypercare and handover]
  VALID -->|Fail| ROLL[Rollback plan]
```

## Suggested structure

```text
.
├── docs/
│   ├── strategy-decision-matrix.md
│   └── wave-planning-template.md
├── runbooks/
│   └── cutover-runbook.md
├── scripts/
│   └── endpoint-check.ps1
└── README.md
```

## Workflow

1. Discover application owners, dependencies, data flows and service criticality.
2. Select a migration strategy per workload and document the rationale.
3. Group workloads into dependency-aware waves.
4. Confirm RTO/RPO, maintenance window, backup and rollback criteria.
5. Execute cutover with technical and business validation.
6. Complete hypercare, operational handover and lessons learned.

Review the decision matrix, copy the wave template for each workload group, and complete the cutover runbook before execution.
