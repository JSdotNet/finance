# Resilience

```meta
date: 2026-12-24
related: [.devbook/arc42/08-crosscutting-concepts.md#external-integration, .devbook/arc42/06-runtime-view.md#fetch-from-an-online-source, .devbook/arc42/adr/0012-observability.md, .devbook/arc42/adr/0020-bank-connections.md]
```

Every call to an online source is made resilient in its adapter, by the standard HTTP resilience
handler. A call that is not safe to repeat is never retried automatically.

## Compared with the Default

```meta
```

Adapted from the organization's [0013: Resilience](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0013-resilience.md), which is still a draft there:

| Default | Finance |
| --- | --- |
| The standard handler on every `HttpClient` | The same, on the bunq, crypto price, and CBS adapters |
| Every called operation is made idempotent | Retries are off for bunq's setup calls instead |
| Polly pipelines for a broker, cache, or SDK | Left out: every source speaks HTTP or is a file |
| Outbox, service discovery, and trace context across services | Left out: Finance has no services of its own |

## Why

```meta
```

- `Finance.ServiceDefaults` adds the handler once, so each adapter behaves the same without code of
  its own.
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

## Consequences

```meta
```

- A source that needs other limits overrides the standard handler's options.
- A failed setup call at bunq needs the user to try again.

## How to Apply

```meta
```

- HTTP clients use `AddStandardResilienceHandler()`: timeouts, retries with growing pauses, and a
  circuit breaker that stops calling a failing source for a while.
- The bunq adapter turns retries off for its three setup calls.
- The call comes first and the save after it. No call runs while a save is open.
- An outage leaves every record as it was, and a message says why.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | A record of its own, with the number and structure of the organization's record 0013. | The choice sat in chapter 08 only. The owner wants the records in line with the app defaults. |
