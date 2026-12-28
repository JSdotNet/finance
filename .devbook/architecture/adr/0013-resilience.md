# Resilience

```meta
date: 2026-12-24
related: [.devbook/architecture/08-crosscutting-concepts.md#external-integration, .devbook/architecture/06-runtime-view.md#fetch-from-an-online-source, .devbook/architecture/adr/0012-observability.md, .devbook/architecture/adr/0020-bank-connections.md]
```

Every call to an online source is made resilient in its adapter, by the standard HTTP resilience
handler. A call that is not safe to repeat is never retried automatically.

## Why

```meta
```

- `Finance.ServiceDefaults` adds the handler once, so each adapter behaves the same without code of
  its own.
- The standard handler retries every HTTP method by default. A `POST` whose answer was lost is then sent
  again, and the write happens twice.
- A retry above the adapter repeats more than the failed call, such as a whole import.
- bunq's setup calls are not safe to repeat, and some allow as few as 10 requests a day.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| A retry loop in a handler or the model | It repeats work that already succeeded and hides the failure. |
| A Polly pipeline written by hand per source | It repeats what the standard handler does, and drifts. |
| No retries at all | A short network fault would then end an import. |
| Retrying writes by default, and switching it off per client | A forgotten client repeats writes without anyone noticing. |

## Consequences

```meta
```

- A source that needs other limits overrides the standard handler's options.
- A write that fails on a passing fault reaches the caller as a failure, unless its client opted in. A
  failed setup call at bunq therefore needs the user to try again.
- A client opts in only when the call is safe to repeat, which someone has to check.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| Polly pipelines for a broker, a cache, or an SDK | None | Every source speaks HTTP or is a file. |
| Every operation behind a call is made idempotent, so it can be retried | bunq's setup calls stay as they are and are never retried | bunq decides how those calls behave. |
| A call that must survive a crash goes through an outbox | None | The user starts every call and can start it again. |
| Addresses from service discovery | A fixed address per source, and a stand-in's address from the AppHost | The sources are outside services. |
| One trace across several services, with no correlation header of its own | One trace inside the application | Finance has no services of its own. |
| A message from outside is recognised as a repeat by its idempotency key | An import skips a line it already holds, [below](#safe-to-repeat) | A bank line carries no such key. |

## How to Apply

```meta
```

- HTTP clients use `AddStandardResilienceHandler()`: timeouts, retries with growing pauses, and a
  circuit breaker that stops calling a failing source for a while. They retry [reads only](#what-is-retried).
- The three setup calls of the bunq adapter are writes, so they are never retried.
- The call comes first and the save after it. No call runs while a save is open.
- An outage leaves every record as it was, and a message says why.
- Resilience stays in the adapter. A handler or the model has no retry loop, and nothing that retries
  runs inside a [save](0005-persistence.md#unit-of-work).

### What Is Retried

```csharp
// Finance.ServiceDefaults: reads are retried, writes are not
http.AddStandardResilienceHandler(options => options.Retry.DisableForUnsafeHttpMethods());
```

| Call | Retried |
| --- | --- |
| `GET`, `HEAD`, `OPTIONS` | Yes |
| `POST`, `PUT`, `PATCH`, `DELETE` | No, unless the client opts in |
| A call refused with 401 or 403 | Never sent again by itself. An expired bunq session ends the import with a message, per [Bank Connections](0020-bank-connections.md#consequences) |

- **Opting in.** A client whose writes are safe to repeat replaces the default handler where it is
  registered: `RemoveAllResilienceHandlers()`, then `AddStandardResilienceHandler()` with its own options.
  The first is marked experimental (EXTEXP0001). The registration suppresses that diagnostic there and says
  why the write is safe to repeat.
- A write that times out may still have happened. The caller reads the current state before it tries again.
- A `GET` that changes something is not safe to retry. It is a defect in the source.
- A client whose calls run longer than the standard 10 seconds an attempt sets its own timeouts in the same
  place, never none.

### Across the Network

The [eight fallacies of distributed computing](https://en.wikipedia.org/wiki/Fallacies_of_distributed_computing)
are assumptions a call to another machine must not make. Each has its answer here:

| Fallacy | The answer in Finance |
| --- | --- |
| The network is reliable | Retries of [what is safe to repeat](#what-is-retried), and a second run that imports nothing twice |
| Latency is zero | A timeout on every call, and no call while a save is open |
| Bandwidth is infinite | An import asks for what is new and reads it page by page |
| The network is secure | HTTPS to every source, and every `POST` to bunq signed |
| Topology does not change | A source's address is an option, so a stand-in can replace it |
| There is one administrator | Each source sets its own limits, and its adapter keeps to them |
| Transport cost is zero | A call happens only when the user asks |
| The network is homogeneous | An adapter translates each source's format into Finance's own terms |

### Safe to Repeat

- An operation is retried automatically only when a second run has the same result as the first.
- An import skips a line that is on record already, by its bank's
  [duplicate rule](../../domain/banking/domain.transaction-import.invariants.md#invariant-a-duplicate-line-records-no-transaction).
  Running it again adds nothing twice.
- That check sits where the command is handled, never only in the screen, and it survives a restart.

### Further Reading

- [Build resilient HTTP apps](https://learn.microsoft.com/dotnet/core/resilience/http-resilience)
