# Messaging

```meta
date: 2026-12-24
related: [.devbook/arc42/adr/0007-application-layer.md, .devbook/arc42/adr/0005-persistence.md, .devbook/arc42/06-runtime-view.md#change-the-budget-through-an-agent]
```

After a save, an in-process change notice tells open screens which records changed, and each screen
reads them again through its query. Finance has no outbox, no integration events, and no broker.

## Compared with the Default

```meta
```

Adapted from the organization's [0008: Messaging](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0008-messaging.md). Only its change notices are taken over:

| Default | Finance |
| --- | --- |
| Domain events handled inside the save | Allowed, but the domain models none yet |
| An outbox for a `[Durable]` handler | Left out: no reaction has to survive a crash |
| Integration events and a broker | Left out: one process, and no other application |
| Change notices over a SignalR hub | In process, through `IChangeNotices` |
| A notice carries the aggregate's version | It carries kind and id, because Finance checks no versions |

## Why

```meta
```

- An import or an agent changes records that an open screen shows. Without a notice the screen goes
  stale.
- A notice that names what changed, without its data, leaves one description of the data: the query.
- An outbox costs storage and a dispatcher, and nothing in Finance needs one.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Pushing the changed data to the screen | A second shape of the data beside the query's. |
| Screens that poll | Constant work for one user, and a change still shows late. |
| An outbox for every event | Finance has no reaction outside its own save. |
| Events between modules | The domain has none, and a module reads another through its contracts. |

## Consequences

```meta
```

- A notice is lost when the application stops. A screen also reloads when it opens, so nothing
  depends on one.
- The first reaction that calls another system reopens this record, because it needs an outbox.

## How to Apply

```meta
```

```csharp
// Finance.Core
public sealed record ChangeNotice(string Kind, string Id); // Kind: "budgeting.budget"

public interface IChangeNotices
{
    event Action<IReadOnlyList<ChangeNotice>>? Changed; // raised on the thread that saved
    void Raise(IReadOnlyList<ChangeNotice> notices);
}
```

- The unit of work raises the notices after the save, never inside it.
- A component subscribes through one `ChangeFeed` service in `Finance.App.Components`. It filters on
  the kinds it shows.
- A component never applies a notice to the data it holds.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | A record of its own, with the number and structure of the organization's record 0008. | The choice sat in the former record 0013, Application Layer. The owner wants the records in line with the app defaults. |
