# Storage

```meta
date: 2026-12-23
related: [.devbook/arc42/04-solution-strategy.md#files-as-the-store, .devbook/arc42/08-crosscutting-concepts.md#persistence, .devbook/arc42/07-deployment-view.md#production, .devbook/arc42/adr/0013-application-layer.md, .devbook/arc42/adr/0012-bank-connections.md]
```

Finance stores its records as JSON files in a folder the user picks under their OneDrive. One PC
uses a data folder, and OneDrive is its backup. A command saves every file it changes as one
unit, and storage itself calls no cloud API. Finance runs no database and no sync service.

| Records | File |
| --- | --- |
| Transactions | One per bank account and month |
| Months, and the budget | One per year |
| Every other list, such as loans or holdings | One per list |

## Why

```meta
```

- Plain files keep the data the user's own. They can open, back up, or move it without Finance.
- OneDrive already gives the user an off-machine copy and version history, at no extra cost and
  with nothing to host.
- One user's finance records are small, so loading them all into memory at start is fast and
  needs no query engine.
- JSON matches records with numbers, dates, and amounts, and .NET reads and writes it with no
  extra dependency.
- The files split by how the records change. A typical edit then rewrites one small file, and a
  closed month's transactions are left alone.
- All crypto holdings share one file, so a price refresh that must update every holding or none
  is a single replace.
- One change can still touch several files. A saved categorisation rule can refile many months,
  and the workbook import fills both Finance and Banking. Replacing each file on its own could
  leave half of such a change after a crash.
- The user works on one PC. That removes version checks, conflict-copy handling, and a screen
  that reloads changed records.

## Saving Several Files as One

```meta
related: [.devbook/arc42/adr/0013-application-layer.md]
```

```mermaid
flowchart TD
    save["A command saves"] --> temp["Write a temporary file beside each changed file"]
    temp --> marker["Write the commit marker, which lists them"]
    marker --> replace["Replace each original"]
    replace --> done["Delete the marker"]
    start["Finance starts"] --> found{"Commit marker found?"}
    found -->|yes| replace
    found -->|no| discard["Delete leftover temporary files"]
```

The marker is the moment the change counts. A crash before it leaves every old file, and a
crash after it is finished at the next start. A repository loads and adds records and never
saves by itself: the command's handler saves once, at its end.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| EF Core with a relational database, the organization's [ADR 0005](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0005-persistence.md) | A database file is not readable by a person, which breaks the ownership goal. Finance deviates on purpose and keeps what that default protects: one save per command. |
| SQLite in the OneDrive folder | A file-sync client copying a live database file can corrupt it. The binary file also hides changes from a person. |
| SQLite locally with a JSON export to OneDrive | Two stores to keep consistent, for a data size that needs no database. |
| A cloud API with a database | Needs a server, hosting, authentication, and a network for every workflow. It contradicts both the no-server constraint and local-first. |
| A sync service beside a local store, as later Backlog built | It solves the use of several devices, which Finance leaves out. |
| Two PCs on one data folder | It needs version checks, conflict handling, and a reload screen for a use the user does not have. |
| One file for all records | Every edit rewrites everything, and OneDrive's version history then says nothing about what changed. |
| One file per aggregate | A price refresh and an import would touch hundreds of files. |
| Markdown files, as early Backlog used | Finance's records are structured data, not prose, and JSON parses them without a custom format. |

## Consequences

```meta
```

- Finance writes its own file unit of work. `JSdotNet.UnitOfWork` builds on EF Core, so it does
  not fit.
- The unit of work spans modules, because the workbook import fills two of them at once.
- Only one copy of Finance runs at a time, so it is the only writer.
- A file edited by hand is read at the next start.
- A second PC on the same folder is unsupported.
  [Risk R1](../11-risks-and-technical-debt.md#risks) covers someone doing it anyway. Finance stores
  no PC name in the folder and gives no warning.
- The split rests on estimates. The first implementation measures it against scenarios Q6 and Q7
  in [Quality Requirements](../10-quality-requirements.md#quality-scenarios).

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-23 | Proposed: one PC per data folder, files split by how records change, and one save per command over several files. | The owner uses one PC per folder, and an import or a price refresh must be saved whole or not at all. |
| 2026-12-23 | Proposed: "never calls a cloud API" narrows to storage itself. | Banking and Finance now read online sources through adapters. |
| 2026-10-06 | Proposed: JSON files in a OneDrive folder, replicated by the OneDrive client, with no database and no sync service. | Plain files keep the data the user's own, and OneDrive already replicates them between the user's PCs. |
