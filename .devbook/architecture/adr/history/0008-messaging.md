# Messaging History

```meta
related: [".devbook/architecture/adr/0008-messaging.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Taken over from the app defaults, reduced to change notices in process: no outbox, no integration events, and no broker. | Finance is one process, and no reaction has to survive a crash. |
