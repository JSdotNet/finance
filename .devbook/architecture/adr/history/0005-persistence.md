# Persistence History

```meta
related: [".devbook/architecture/adr/0005-persistence.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0005. Was 0002, Storage. A save across modules becomes a proposal. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: one PC per data folder, files split by how records change, and one save per command over several files. | The owner uses one PC per folder, and an import or a price refresh must be saved whole or not at all. |
| 2026-12-23 | Proposed: "never calls a cloud API" narrows to storage itself. | Banking and Finance now read online sources through adapters. |
| 2026-10-06 | Proposed: JSON files in a OneDrive folder, replicated by the OneDrive client, with no database and no sync service. | Plain files keep the data the user's own, and OneDrive already replicates them between the user's PCs. |
