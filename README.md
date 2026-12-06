<div align="center">

<img src="https://capsule-render.vercel.app/api?type=rounded&height=150&color=0:052E16,50:0F766E,100:38BDF8&text=AZURE%20ARCHITECTURE%20BLUEPRINTS&fontColor=FFFFFF&fontSize=31&animation=twinkling" width="100%" alt="Azure Architecture Blueprints"/>

![Azure](https://img.shields.io/badge/Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-0F766E?style=for-the-badge)
![Runbooks](https://img.shields.io/badge/Migration_Runbooks-16A34A?style=for-the-badge)

**Plan cloud migration with clear decisions, controlled cutovers and rollback readiness.**

</div>

## 🎯 Project Overview

A reusable migration planning toolkit covering discovery, dependency mapping, strategy selection, migration waves, cutover, validation and operational handover.

This is a blueprint and runbook collection. It does not represent a completed customer migration or guarantee a specific RTO/RPO.

## 🗺️ Migration Lifecycle

```mermaid
flowchart TD
  DISC[Discover workloads] --> ASSESS[Assess dependencies and risks]
  ASSESS --> STRAT[Select migration strategy]
  STRAT --> WAVE[Build migration waves]
  WAVE --> READY[Pre-migration readiness]
  READY --> CUT[Approved cutover]
  CUT --> TEST[Technical and business validation]
  TEST -->|Pass| HYPER[Hypercare and handover]
  TEST -->|Fail| ROLL[Rollback and restore]
```

## 📁 Repository Structure

```text
.
├── docs/
│   ├── strategy-decision-matrix.md
│   ├── wave-planning-template.md
│   ├── pre-migration-checklist.md
│   └── post-migration-validation.md
├── runbooks/
│   └── cutover-runbook.md
├── scripts/
│   └── endpoint-check.ps1
├── LICENSE
└── README.md
```

## 🧭 Included Assets

| Asset | Purpose |
|---|---|
| [Strategy Decision Matrix](docs/strategy-decision-matrix.md) | Compare rehost, replatform, refactor, retire and retain |
| [Wave Planning Template](docs/wave-planning-template.md) | Group workloads by dependency and readiness |
| [Cutover Runbook](runbooks/cutover-runbook.md) | Go/no-go, execution, validation and rollback |
| [Endpoint Check](scripts/endpoint-check.ps1) | Basic TCP reachability validation for HTTP(S) endpoints |

## ⚡ Quick Start

Review the strategy matrix, copy the wave template for each workload group, and complete the runbook with named owners, approved change windows, backup evidence, RTO/RPO and measurable rollback triggers.

Run the endpoint helper from PowerShell:

```powershell
./scripts/endpoint-check.ps1 -Uri https://example.com,https://management.azure.com
```

## ✅ Governance Checklist

- [ ] Application owner and technical owner identified
- [ ] Dependency map and data flows reviewed
- [ ] Network, identity and security readiness confirmed
- [ ] Backup and restore evidence available
- [ ] RTO/RPO and outage tolerance approved by service owner
- [ ] Go/no-go authority and rollback trigger agreed
- [ ] Monitoring and hypercare ownership assigned

## 📌 Maintainer

[rahulsharma582](https://github.com/rahulsharma582) · Azure Architecture · Migration Planning · Operations
