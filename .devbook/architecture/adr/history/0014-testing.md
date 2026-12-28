# Testing History

```meta
related: [".devbook/architecture/adr/0014-testing.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Taken over from the app defaults: one C# test set on xUnit v3, with Playwright on the real Windows application instead of a web host. | One language covers every test, and the real application proves the MAUI shell too. |
