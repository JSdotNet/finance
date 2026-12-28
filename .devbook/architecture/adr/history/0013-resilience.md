# Resilience History

```meta
related: [".devbook/architecture/adr/0013-resilience.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Taken over from the app defaults: the standard HTTP resilience handler in each online adapter, without an outbox. | Every source speaks HTTP or is a file, and the user can start a call again. |
