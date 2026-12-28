# Messaging

```meta
date: 2026-12-24
related: [.devbook/architecture/adr/0007-application-layer.md, .devbook/architecture/adr/0005-persistence.md, .devbook/architecture/06-runtime-view.md#change-the-budget-through-an-agent]
```

After a save, an in-process change notice tells open screens which records changed, and each screen
reads them again through its query. Finance has no outbox, no integration events, and no broker.

## Why

```meta
```

- An import or an agent changes records that an open screen shows. Without a notice the screen goes
  stale.
- A notice that names what changed, without its data, leaves one description of the data: the query.
- Most reactions stay in their module. Handled inside the save, they commit with the command or not at
  all.
- An outbox costs storage and a dispatcher, and nothing in Finance needs one.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Pushing the changed data to the screen | A second shape of the data beside the query's, and a lost or reordered message shows wrong data. |
| Screens that poll | Constant work for one user, and a change still shows late. |
| An outbox for every event | Finance has no reaction outside its own save. |
| Reactions after the save, without an outbox | A crash in between loses them. |
| Events between modules | The domain has none, and a module reads another through its contracts. |

## Consequences

```meta
```

- A notice is lost when the application stops. A screen also reloads when it opens, so nothing
  depends on one.
- A reaction inside the save that fails or is slow makes the command fail or slow.
- The first reaction that calls another system reopens this record, because it needs an outbox.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| An outbox for a reaction marked `[Durable]`: a table, a dispatcher that retries in order and gives up after ten attempts, and idempotent handlers | None | No reaction has to survive a crash. |
| Integration events: minimal, versioned contracts for another module or application | None | Finance is one process, and no other application listens. |
| A broker, chosen in a decision of its own and never called inside the transaction | None | There is nothing to publish. |
| Event handlers and dispatching from `JSdotNet.UnitOfWork` | `Finance.Core` adds both with the first event; `IDomainEvent` comes from `JSdotNet.Domain` | The package builds on EF Core. |
| Change notices over a SignalR hub, sent to the users who may see the record | In process, through `IChangeNotices` | Screens and handlers share one process. |
| A screen also reloads when its connection returns | Only when it opens | There is no connection to lose. |
| A notice carries the aggregate's version | It carries kind and id | Finance checks no versions. |

## How to Apply

```meta
```

```mermaid
flowchart LR
    handler["Command handler"] -->|changes| aggregate["Aggregate"]
    handler -->|saves| work["Unit of work"]
    aggregate -.->|"events, once there are any"| work
    work -.-> reaction["Reaction in the same save"]
    work -->|"after the save"| notice["Change notice"] --> screen["Open screen runs its query again"]
```

### Domain Events

The domain models no event yet. When a rule first needs a reaction, these rules apply:

- An event is a past-tense record that implements `IDomainEvent`. An aggregate
  [raises it](0006-domain-layer.md#rules) with its new state.
- The unit of work hands each event to its handlers before it writes, once per event. A reaction is saved
  with the command, or neither is.
- A reaction stays inside its own module. It changes other aggregates through their repositories, never
  saves by itself, and leaves the aggregate that raised the event alone.
- A reaction that refuses makes the whole command fail, and nothing is written.
- A reaction makes no outside call, for the same reason a command handler makes none inside its
  [save](0005-persistence.md#unit-of-work).
- An integration test makes a reaction refuse and finds nothing of the command on disk.

### Change Notices

```csharp
// Finance.Core
public sealed record ChangeNotice(string Kind, string Id); // Kind: "budgeting.budget"

public interface IChangeNotices
{
    event Action<IReadOnlyList<ChangeNotice>>? Changed; // raised on the thread that saved
    void Raise(IReadOnlyList<ChangeNotice> notices);
}
```

- The unit of work raises one notice per aggregate the command changed. It does so after the save and
  never inside it, because a screen could then read the old state. A save that fails raises none.
- Delivery is best effort. Nothing that must happen depends on a notice.
- A component subscribes through one `ChangeFeed` service in `Finance.App.Components`. It filters on
  the kinds it shows.
- A component never applies a notice to the data it holds.
