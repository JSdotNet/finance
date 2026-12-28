# Persistence

```meta
date: 2026-12-29
related: [.devbook/architecture/04-solution-strategy.md#files-as-the-store, .devbook/architecture/08-crosscutting-concepts.md#persistence, .devbook/architecture/07-deployment-view.md#production, .devbook/architecture/adr/0007-application-layer.md]
```

Finance stores its records as JSON files in a folder the user picks under their OneDrive, with no
database. Each module owns its files. A command handler saves its changes as one unit, and a query
reads through a port without loading an aggregate.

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
- The pattern outlives the storage engine. A repository, one save per command, and a read port would
  stay the same over a database.
- The user works on one PC. That removes version checks, conflict handling, and a reload screen.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| EF Core with a relational database | A person cannot read a database file, which breaks the ownership goal. |
| SQLite in the OneDrive folder | A sync client copying a live database file can corrupt it. |
| SQLite locally with a JSON export | Two stores to keep consistent, for data that needs no database. |
| A cloud API or a sync service | Needs hosting and a network, which the constraints rule out. |
| Two PCs on one data folder | It needs conflict handling for a use the user does not have. |
| One file for all records | Every edit rewrites everything, and version history says nothing. |
| One file per aggregate | A price refresh and an import would touch hundreds of files. |
| A query that loads an aggregate and maps it | It builds an object with rules only to read a few fields. |
| A read port per aggregate, such as `IMonthReads` | One interface and one class per aggregate, for what one generic `IReadOnly<T>` does. |
| A repository that saves by itself | A command that touches two repositories can half succeed. |

## Consequences

```meta
```

- Finance writes and tests its own unit of work, including recovery after a crash.
- No outside call fits inside a save, so a use case that needs one is split around it.
- Only one copy of Finance runs at a time, so it is the only writer.
- A file edited by hand is read at the next start.
- A stored name can differ from the code's name after a rename, until a migration of its own changes it.
- Each module carries two ways to its records: a repository that changes them and a port that only reads.
- A second PC on the same folder is unsupported and gets no warning.
  [Risk R1](../11-risks-and-technical-debt.md#risks) covers it.
- The file split rests on estimates. The first implementation measures it against scenarios Q6 and
  Q7 in [Quality Requirements](../10-quality-requirements.md#quality-scenarios).

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| EF Core over a database | JSON files | The user must be able to read their own data. |
| One database transaction per command | One file save per command, all or nothing | Files have no transaction of their own. |
| The package `JSdotNet.UnitOfWork` | A file unit of work in `Finance.Core` | The package builds on EF Core. |
| A concurrency token per aggregate, and a conflict on a stale write | None | One PC and one running copy write the folder. |
| Migrations that a separate runner applies | A `schemaVersion` per file, migrated in memory on load | There is no database to migrate before the start. |
| A migration that removes data is split over two releases, so the older code keeps working | None | One running copy reads the folder, and it migrates each file itself. |
| A read-only database context behind `IReadOnly<T>` | The same port, over the records in memory | Everything is [loaded at start](../06-runtime-view.md#start-and-load). |
| Code for the EF Core mapping, repository, row version, and read-only context | None | There are no tables to map. The first module writes the mapping to JSON. |
| Raw SQL through EF Core for a hot path, and no Dapper beside it | None | There is no SQL. |
| A projection that repeats what the aggregate computes, because the database cannot call it | The query calls the domain function | The records are in memory, so nothing is translated. |
| Commands of one module that commit together, inside `InTransactionAsync` | Only as part of the [proposal](#proposed) | No use case needs it before the workbook import. |
| The unit of work hands an aggregate's events to their handlers before it writes | None yet | The [domain models no event](0008-messaging.md#domain-events). |
| A local-first application keeps its data in one SQLite file, with a table prefix per module, and migrates it at start | JSON files, migrated on load | A person cannot read a database file. |
| A separate data project when two hosts store differently | None | Finance has one host. |
| A write to another store after the commit, idempotent and carrying the aggregate's version | Only for what stays on the PC, such as a [bank secret](0020-bank-connections.md) | It cannot join the file save, and the user can set it up again. |
| A use case that records its intent, calls out, and then saves the answer | None | It needs an outbox, which [Messaging](0008-messaging.md) leaves out. |

## How to Apply

```meta
```

### Storage Folder

A module's `Storage/` folder is the only place that touches its files. Folder rules keep it out of
`Domain/`, per [Dependency Rules](0004-solution-structure.md#dependency-rules):

```text
src/Budgeting/Finance.Budgeting/
  Storage/
    BudgetRepository.cs      implements IBudgetRepository, for commands
    BudgetRecords.cs         implements IReadOnly<Budget>: the records in memory, for queries
    BudgetingUnitOfWork.cs   implements IBudgetingUnitOfWork: the save a command handler ends with
```

- In a module with several areas, each aggregate's repository sits in `<Area>/Storage/`. The unit of
  work belongs to the whole module and sits in `Storage/` at its root.
- The mapping to JSON lives here and never as attributes on an aggregate. A repository rebuilds an
  aggregate through its [`Restore`](0006-domain-layer.md#storing-an-immutable-aggregate) method.
- There is one repository per aggregate root and never one for a child entity.
- The domain assigns every id. Storage never makes one up.
- A module reads and writes only its own files.
- A repository hands the unit of work each aggregate it adds or replaces.

### Files

| Records | File |
| --- | --- |
| Transactions | One per bank account and month |
| Months, and the budget | One per year |
| Every other list, such as loans or holdings | One per list |

All crypto holdings share one file, so a price refresh that updates every holding or none is one
replace. The conventions inside a file are in
[Persistence](../08-crosscutting-concepts.md#persistence).

- A change to a file's format raises its `schemaVersion` and brings the migration in the same pull
  request.
- A migration that drops data is named in that pull request, with the way to undo it.
- Going back to an older build is safe only while the format is unchanged. After that, Finance is
  [fixed forward](../building-blocks/ci-cd-pipeline.md#rollback).

### Stored Names

A name that is stored outlives the code that wrote it. Renaming or moving a class, project, or module
therefore changes no stored name by itself.

- File names, JSON property names, settings keys, and stored enum values are written out as literals. None
  is derived from a type, a namespace, or an assembly.
- An enum is stored as a token such as `in_progress`, never as its number, because a member added in the
  middle changes every number after it.
- Renaming what is stored is a change of its own, with a migration and a higher `schemaVersion`. Finance
  reads the old name for as long as a file can still hold it.

### Unit of Work

Each module declares its own port, such as `IBudgetingUnitOfWork`, because one save changes one module.

- A repository loads, adds, and replaces. It never saves, and it opens no file for writing.
- The handler saves its module's unit of work once, as its last step.
- The unit of work writes every changed file and then raises the
  [change notices](0008-messaging.md#change-notices).
- No remote call runs while a save is open. It cannot be rolled back.
- A handler that needs an outside answer gets it first and saves after it. An outage then
  leaves every record as it was.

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

- A temporary file has the name of its original with `.tmp` behind it, and the marker is `save.commit`.
  Finance reads neither as a record, so a copy that OneDrive uploads does no harm.
- A failure before the marker exists fails the save. Finance deletes the temporary files it wrote.
- A failure after it, such as a file OneDrive has locked, does not undo the save. Finance tries the
  replace again before the next save, and at the next start at the latest.

### Read Side

A query loads no aggregate through a repository. Its handler takes `IReadOnly<T>` and projects to its own
`Response`:

```csharp
// Finance.Budgeting/Queries/GetBudget.cs
public static class GetBudget
{
    [ValidatableType]
    public sealed record Query(int Year);

    public sealed record Line(Guid CostCategoryId, Money MonthlyAmount);

    public sealed record Response(int Year, IReadOnlyList<Line> Lines);

    internal sealed class Handler(IReadOnly<Budget> budgets) : IQueryHandler<Query, Response>
    {
        private static readonly Error NotFound =
            Error.NotFound("budgeting.budget.not-found", "There is no budget for this year.");

        public Task<Result<Response>> Handle(Query query, CancellationToken ct) =>
            Task.FromResult(Find(query.Year));

        private Result<Response> Find(int year) =>
            budgets.Query
                .Where(budget => budget.Id == year)
                .Select(budget => new Response(
                    budget.Id, budget.Lines.Select(line => new Line(line.CostCategoryId, line.MonthlyAmount)).ToList()))
                .SingleOrDefault() is { } response ? response : NotFound;
    }
}
```

- A query handler takes `IReadOnly<T>`, declared in `Finance.Core`. It never takes a repository or a
  unit of work.
- Architecture tests hold two rules: no query handler takes a repository, and no type in `Storage/` but
  the unit of work starts a save.
- It projects straight to its own `Response` and changes nothing.
- A projection that several use cases share becomes an extension method beside them, not a port.
- A figure the domain calculates comes from its domain function or service, which the query calls. A
  projection never writes a calculation again.
- Each module reads only its own records.

## Proposed

```meta
```

**Shared Transaction Across Modules.** The standing choice lets a command save the files of its own
module only. The proposal lets a step across modules share one save.

**For it**

- Importing a workbook fills both Finance and Banking. One save makes that all or nothing.
- There is no compensating step to write and no half-finished import for the user to see.
- Every module writes under the same data folder, so one save can hold all their files.

**Rejected**

| Alternative | Why it lost |
| --- | --- |
| Two saves, with a step that undoes the first | A crash between them leaves half an import. |
| A stored reaction that finishes the second module later | It needs an outbox, which [Messaging](0008-messaging.md) leaves out. |
| One unit of work for all modules | It would let every module write every file. |
| A distributed transaction over several stores | It needs a coordinator, and it hides the cost of a split. |

**Consequences**

- Moving a module to a store of its own means rewriting each step it shares. The step's name in the code
  shows where that cost lands.
- The save grows, so it stays free of outside calls like any other.

**How**

A command handler of the module that owns the step names it. It runs its own command and the other
module's inside `InTransactionAsync`. The use-case names below are examples:

```csharp
// Finance.Personal/Commands/ImportWorkbook.cs
internal sealed class Handler(
    ICommandHandler<ImportMonths.Command, ImportMonths.Response> months,
    ICommandHandler<ImportTransactionsCommand, ImportTransactionsResponse> transactions, // Finance.Banking.Contracts
    IPersonalUnitOfWork unitOfWork)
    : ICommandHandler<Command, Response>
{
    public Task<Result<Response>> Handle(Command command, CancellationToken ct) =>
        unitOfWork.InTransactionAsync<Response>(async token =>
        {
            if (await months.Handle(new(command.Path), token) is Failure refused)
                return refused;
            return await transactions.Handle(new(command.Path), token) switch
            {
                Ok<ImportTransactionsResponse> imported => new Response(imported.Value.Count),
                Failure failed => failed,
            };
        }, ct);
}
```

Every module's unit of work joins the open step. `SharedSave` stands for the part of `Finance.Core` that
holds the one list of files:

```csharp
// Finance.Banking/Storage/BankingUnitOfWork.cs
public Task<Result<T>> InTransactionAsync<T>(Func<CancellationToken, Task<Result<T>>> work, CancellationToken ct) =>
    shared.RunAsync(work, ct); // opens a step, or joins an open one

public Task<Result> SaveChangesAsync(CancellationToken ct) =>
    shared.SaveAsync(staged, ct); // adds to an open step; without one, saves on its own
```

- When accepted, it replaces the rule that one save changes one module. The
  [pipeline's rule](../building-blocks/handler-pipeline.md#rules) that a handler calls no other handler of
  its module then gets this one exception.
- Each inner command goes through its own pipeline and saves as it always does. Inside an open step,
  that save adds its files to one shared list.
- An inner command runs within the turn of the outer one, so it does not wait for its own.
- Only the outer step writes the commit marker. A `Failure` or an exception it returns drops every
  temporary file and every new state in memory.
- Every unit of work joins an open step before it saves. Without an open step it saves on its own.
- When an inner step fails, only its own files leave the list. The outer step decides what follows.
- Change notices of every module wait for the outer save, and are dropped when it fails.
- A module with a store of its own could not join the step. It would need a stored reaction, and no module
  has one.
- A module still changes another module only by sending its command from `.Contracts`. A caller outside
  every module, such as a screen, never opens a step.
- An integration test per step makes the last module refuse and finds nothing of the earlier ones.

**Decided when** the workbook import is built.
