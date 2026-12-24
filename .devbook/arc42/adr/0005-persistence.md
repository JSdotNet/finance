# Persistence

```meta
date: 2026-12-24
related: [.devbook/arc42/04-solution-strategy.md#files-as-the-store, .devbook/arc42/08-crosscutting-concepts.md#persistence, .devbook/arc42/07-deployment-view.md#production, .devbook/arc42/adr/0007-application-layer.md]
```

Finance stores its records as JSON files in a folder the user picks under their OneDrive, with no
database. Each module owns its files. A command handler saves its changes as one unit, and a query
reads through a port without loading an aggregate.

## Compared with the Default

```meta
```

This replaces the storage engine of the organization's [0005: Persistence](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0005-persistence.md) and keeps its pattern:

| Default | Finance |
| --- | --- |
| EF Core over a database | JSON files; the user must be able to read their own data |
| One transaction per command | One file save per command, all or nothing |
| `JSdotNet.UnitOfWork` | Finance's own file unit of work, because that package builds on EF Core |
| A concurrency token per aggregate | Left out: one PC and one running copy write the folder |
| Migrations through a runner | A `schemaVersion` per file, migrated in memory on load |
| A read-only `DbContext` behind `IReadOnly<T>` | The same port, over the records in memory |
| [0005a](#proposed), a transaction across modules, proposed | Proposed too, as one file save across modules |

## Why

```meta
```

- Plain files keep the data the user's own. They can open, back up, or move it without Finance.
- OneDrive already gives an off-machine copy and version history, with nothing to host.
- One person's records are small. Loading them all at start is fast and needs no query engine.
- A module that owns its files can change them without asking another module.
- A repository that saves on its own can save half of a change. With one save per command,
  everything is saved or nothing is.
- One change can touch several files. A saved categorisation rule can refile many months, so
  replacing each file on its own could leave half of it after a crash.
- The user works on one PC. That removes version checks, conflict handling, and a reload screen.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| EF Core with a relational database, the default | A person cannot read a database file, which breaks the ownership goal. |
| SQLite in the OneDrive folder | A sync client copying a live database file can corrupt it. |
| SQLite locally with a JSON export | Two stores to keep consistent, for data that needs no database. |
| A cloud API or a sync service | Needs hosting and a network, which the constraints rule out. |
| Two PCs on one data folder | It needs conflict handling for a use the user does not have. |
| One file for all records | Every edit rewrites everything, and version history says nothing. |
| One file per aggregate | A price refresh and an import would touch hundreds of files. |
| A repository that saves by itself | A command that touches two repositories can half succeed. |

## Consequences

```meta
```

- Finance writes and tests its own unit of work, including recovery after a crash.
- Only one copy of Finance runs at a time, so it is the only writer.
- A file edited by hand is read at the next start.
- A second PC on the same folder is unsupported and gets no warning.
  [Risk R1](../11-risks-and-technical-debt.md#risks) covers it.
- The file split rests on estimates. The first implementation measures it against scenarios Q6 and
  Q7 in [Quality Requirements](../10-quality-requirements.md#quality-scenarios).

## How to Apply

```meta
```

### Files

| Records | File |
| --- | --- |
| Transactions | One per bank account and month |
| Months, and the budget | One per year |
| Every other list, such as loans or holdings | One per list |

All crypto holdings share one file, so a price refresh that updates every holding or none is one
replace. The conventions inside a file are in
[Persistence](../08-crosscutting-concepts.md#persistence).

### Unit of Work

- A repository loads and adds. It never saves.
- The handler saves its module's unit of work once, as its last step.
- No remote call runs while a save is open. A handler that needs an outside answer gets it first.

### Saving Several Files as One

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

The change counts from the moment the marker exists. A crash before it leaves every old file, and a
crash after it is finished at the next start.

### Read Side

- A query handler takes `IReadOnly<T>`, declared in `Finance.Core`. It never takes a repository or a
  unit of work.
- It projects straight to its own `Response` and changes nothing.

## Proposed

```meta
```

**0005a: Shared Transaction Across Modules.** Adapted from the organization's proposed [0005a: Shared Transaction Across Modules](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0005a-shared-transaction-across-modules.md). The
standing choice lets a command save the files of its own module only. The proposal lets a step across
modules share one save.

- **For it:** importing a workbook fills both Finance and Banking. One save makes that all or
  nothing, with no compensating step.
- **How:** the module that owns the step runs its own command and the other module's inside
  `InTransactionAsync`. Only the outer step writes the commit marker.
- **Changed from the default:** the default shares a database connection between schemas. Finance
  shares one list of changed files, because every module writes under the same data folder.
- **Boundary kept:** a module still changes another module only by sending its command from
  `.Contracts`.
- **Decided when:** the workbook import is built.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Takes the number and structure of the organization's record 0005. Was 0002, Storage. A save across modules becomes a proposal, 0005a. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: one PC per data folder, files split by how records change, and one save per command over several files. | The owner uses one PC per folder, and an import or a price refresh must be saved whole or not at all. |
| 2026-12-23 | Proposed: "never calls a cloud API" narrows to storage itself. | Banking and Finance now read online sources through adapters. |
| 2026-10-06 | Proposed: JSON files in a OneDrive folder, replicated by the OneDrive client, with no database and no sync service. | Plain files keep the data the user's own, and OneDrive already replicates them between the user's PCs. |
