# Application Layer History

```meta
related: [".devbook/architecture/adr/0007-application-layer.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0007. Joins the former 0013, Application Layer, and 0003, Error Handling. | The owner wants Finance's records in line with the app defaults, which decide both together. |
| 2026-12-23 | Proposed: one handler per use case in the `JSdotNet.Handlers` pipeline, called in process by screens and MCP tools. | Tracing, validation, and error handling are then written once and hold for every caller. |
| 2026-12-23 | Proposed: the union `Result<T>` of `JSdotNet.Results` instead of Finance's own record with a success flag. | The compiler can then check that every outcome is handled. |
| 2026-10-08 | Proposed: `Result` and `Result<T>` for expected outcomes, exceptions for technical faults, and the UI mapping a failed `Result` to a message. | Adopted from the organization's former ADR 0004 (result objects for expected failures). |
