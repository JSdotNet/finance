# Package Management History

```meta
related: [".devbook/architecture/adr/0002-package-management.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Taken over from the app defaults: central versions with lock files, and a 72-hour publish age except for `JSdotNet.*`. | Two restores of one commit give the same packages, and an aged version is a safer choice. |
