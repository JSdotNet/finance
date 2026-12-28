# Domain Layer History

```meta
related: [".devbook/architecture/adr/0006-domain-layer.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Taken over from the app defaults: rich aggregates, with named rules only for what refuses a change. Immutable aggregates are a proposal on trial. | Most of Finance's rules calculate, and a knockout test says nothing about a figure. |
