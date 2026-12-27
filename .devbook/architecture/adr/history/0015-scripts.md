# Scripts History

```meta
related: [".devbook/architecture/adr/0015-scripts.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0015. Was 0009, Scripting. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: PowerShell 7 for scripts that only run commands, and C# for scripts with logic. | A script of three commands is shorter in PowerShell, and logic needs types, packages, and a debugger. |
| 2026-11-24 | Proposed: the scripts run on the .NET 11 SDK. | The runtime moved to .NET 11. |
| 2026-10-08 | Proposed: .NET 10 file-based apps under `scripts/`, run with `dotnet run`. | Adopted from the organization's former ADR 0019 (C# standalone script files). |
