# Frontend History

```meta
related: [".devbook/architecture/adr/0010-frontend.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the name and structure of the organization's record 0010. Joins the former 0001, Desktop Stack, and 0010, Styling. | The owner wants Finance's records in line with the app defaults, which decide both together. |
| 2026-12-23 | Proposed: the executable is named `Finance.App.Maui` and its components `Finance.App.Components`. | The names follow [the solution structure record](../0004-solution-structure.md)'s layout. |
| 2026-11-24 | Proposed: MAUI on .NET 11, on CoreCLR and without the Compatibility package. | The runtime moved to .NET 11, whose MAUI defaults to CoreCLR and drops the Compatibility package. |
| 2026-10-08 | Proposed: CSS custom properties declared once in the UI library, with values owned by `.devbook/design/`. | Adopted from the organization's former ADR 0011 (centralized styling variables). |
| 2026-10-06 | Proposed: .NET MAUI Blazor Hybrid on Windows, started by Aspire. | Following Backlog's early desktop choice. |
