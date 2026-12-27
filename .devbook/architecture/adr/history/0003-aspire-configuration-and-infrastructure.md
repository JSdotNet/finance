# Aspire, Configuration and Infrastructure History

```meta
related: [".devbook/architecture/adr/0003-aspire-configuration-and-infrastructure.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0003. Was 0006, Orchestration. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: the application joins through `Aspire.Hosting.Maui`, and stand-ins for the online sources run beside it. | Aspire has its own way to start a MAUI application, and Finance now calls online sources. |
| 2026-11-24 | Proposed: Aspire 17, with the AppHost on `Microsoft.NET.Sdk` adding projects through `AddDotnetProject`. | Aspire 17 made the AppHost SDK and `AddProject` obsolete. |
| 2026-10-08 | Proposed: Aspire in development only, with `Finance.AppHost` and `Finance.ServiceDefaults` and no hard-coded ports. | Adopted from the organization's former ADR 0003 (Aspire for ASP.NET services), as Backlog applies it. |
