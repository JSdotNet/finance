# Solution Structure History

```meta
related: [".devbook/architecture/adr/0004-solution-structure.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the name and structure of the organization's record 0004. Was Modularity. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: one project per module with feature folders, `Finance.Personal` for the `finance` context, and English names. | Code that changes together then sits together, and Finance has no code to move. |
| 2026-12-23 | Proposed: a third bounded context, `budgeting`, which Finance reads through its ACL. | The budget has its own lifecycle, apart from the months that compare against it. |
| 2026-10-08 | Proposed: one project per responsibility around the `finance` context, with the store port in `Finance.Domain` and no `.Abstractions` project until a second context exists. | Adopted from the organization's former ADR 0005 (modular monolith) and ADR 0014 (persistence boundaries), as Backlog applies them. |
