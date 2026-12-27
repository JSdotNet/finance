# Package Management History

```meta
related: [".devbook/architecture/adr/0002-package-management.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0002. Was 0007. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: a minimum publish age of 72 hours, with `JSdotNet.*` excepted, and nested props files that import the root. | A version that has been public for days is a safer choice, and a new project should be right without copying anything. |
| 2026-11-25 | Proposed: transitive pinning on, with a committed `packages.lock.json` per project restored in locked mode. | Two restores of one commit then give the same packages, and Finance has no code to migrate. |
| 2026-10-08 | Proposed: Central Package Management with versions only in `Directory.Packages.props` and transitive pinning off. | Adopted from the organization's former ADR 0002 (central package management), as Backlog applies it. |
