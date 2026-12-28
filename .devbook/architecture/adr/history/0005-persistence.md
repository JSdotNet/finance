# Persistence History

```meta
related: [".devbook/architecture/adr/0005-persistence.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-29 | Named the temporary files and the commit marker, and what a failed write does while Finance runs. | The record covered a crash but not a file that OneDrive has locked. |
| 2026-12-24 | Taken over from the app defaults, with another store: JSON files in a OneDrive folder instead of EF Core over a database. A shared save across modules is a proposal. | The user must be able to read and keep their own data. |
