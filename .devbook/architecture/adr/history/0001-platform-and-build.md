# Platform and Build History

```meta
related: [".devbook/architecture/adr/0001-platform-and-build.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0001. Was 0008, Runtime. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: one build policy, with every warning an error and CS8509 named. | A new warning should stop while the code is written, and the `Result<T>` union depends on CS8509. |
| 2026-11-24 | Proposed: .NET 11 with C# 15, SDK pinned in `global.json`, following the newest GA release. | Support for a standard-term release now lasts as long as for a long-term one. |
| 2026-10-08 | Proposed: .NET 10 with C# 14, set once in `Directory.Build.props`, in a `.slnx` solution. | Adopted from the organization's former ADR 0001 (Adopt .NET 10), as Backlog applies it. |
