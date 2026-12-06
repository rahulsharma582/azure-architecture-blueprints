# Cutover Runbook

Complete the placeholders and obtain change approval before execution.

## Before cutover
- [ ] Confirm change ticket, owners, contact bridge and approved window.
- [ ] Confirm backup completion and restore evidence.
- [ ] Validate source/target dependencies, DNS, firewall and identity.
- [ ] Confirm monitoring dashboards, alerts and test cases.
- [ ] Publish go/no-go criteria and rollback decision owner.

## During cutover
- [ ] Announce start and freeze scope.
- [ ] Execute the approved migration steps in order.
- [ ] Validate infrastructure, connectivity, application health and data integrity.
- [ ] Obtain business-owner acceptance.
- [ ] Record decisions, issues and deviations.

## Rollback
Trigger rollback when an approved go/no-go condition is breached, data integrity cannot be established, or critical service health fails beyond the agreed threshold.
- [ ] Stop further changes.
- [ ] Restore last known-good routing/configuration or recover from approved backup.
- [ ] Validate service and data consistency.
- [ ] Notify stakeholders and document the result.

## After cutover
- [ ] Monitor through the agreed hypercare period.
- [ ] Confirm backup, alerting, access and support ownership.
- [ ] Close change only after business sign-off.
