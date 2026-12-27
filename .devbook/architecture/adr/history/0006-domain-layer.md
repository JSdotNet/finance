# Domain Layer History

```meta
related: [".devbook/architecture/adr/0006-domain-layer.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0006. Was 0014. Immutable aggregates stay a proposal. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: immutable aggregates as a trial, and named rules only for invariants that refuse a change. | The owner chose the trial. Undo and rollback need the state before a change. |
