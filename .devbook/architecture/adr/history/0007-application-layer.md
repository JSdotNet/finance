# Application Layer History

```meta
related: [".devbook/architecture/adr/0007-application-layer.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Taken over from the app defaults: one handler per use case in a pipeline, returning a `Result<T>` union. | Screens and tools for an agent then follow the same rules. |
