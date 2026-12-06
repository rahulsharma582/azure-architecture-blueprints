# Migration Wave Planning Template

Copy this table per wave and replace all placeholders before approval.

| Field | Value |
|---|---|
| Wave ID | WAVE-XX |
| Workloads | <application and component names> |
| Business owner | <name/team> |
| Technical owner | <name/team> |
| Dependencies | <upstream/downstream systems> |
| Migration approach | <rehost/replatform/refactor/retire/retain> |
| Target platform/region | <Azure service and region> |
| RTO / RPO | <approved values> |
| Change window | <approved date/time/time zone> |
| Backup verification | <evidence/link> |
| Validation owner | <name/team> |
| Rollback trigger | <measurable condition> |
| Go/no-go approver | <name/role> |

## Entry criteria
- Dependencies and data flows are documented.
- Security, network, identity and capacity reviews are complete.
- Backup restore has been tested where applicable.
- Monitoring and support ownership are agreed.

## Exit criteria
- Application and business validation passed.
- Monitoring and alert routing are active.
- Operational documentation and ownership are handed over.
- Rollback window and post-migration actions are closed.
