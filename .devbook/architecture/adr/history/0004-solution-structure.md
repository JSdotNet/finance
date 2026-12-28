# Solution Structure History

```meta
related: [".devbook/architecture/adr/0004-solution-structure.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Taken over from the app defaults: a modular monolith with one file per use case and a `.Contracts` project per module, without an `.Api` project. | Code that changes together sits together, and Finance has no HTTP API. |
