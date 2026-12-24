# Observability

```meta
date: 2026-12-24
related: [.devbook/arc42/08-crosscutting-concepts.md#observability, .devbook/arc42/08-crosscutting-concepts.md#privacy-and-security, .devbook/arc42/adr/0003-aspire-configuration-and-infrastructure.md, .devbook/arc42/adr/0007-application-layer.md, .devbook/arc42/07-deployment-view.md#production]
```

Finance emits OpenTelemetry logs, traces, and metrics, wired once in `Finance.ServiceDefaults`. The
handler pipeline traces and logs every use case. No signal carries financial data, and nothing leaves
the PC unless the user switches it on.

## Why

```meta
```

- One vendor-neutral standard covers all three signals.
- The [handler pipeline](../building-blocks/handler-pipeline.md#interfaces) records each use case
  once, in the same shape. A handler does not log its own start, end, or failure.
- The pipeline logs the rule that refused and never the command, so no amount reaches a log that
  way.
- Telemetry wired by hand in each project drifts apart and is easy to forget.
- A failure in the installed application needs a trace the user can open without a cloud account.
- Application Insights shows a fault without the user having to look for a file. It leaves the PC, so
  it stays off until the user chooses it.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Application Insights on by default | Sending anything off the PC is the user's choice. |
| A block-list of financial fields | A new field would leak until someone thinks of it. |
| No diagnostics in an installed copy | A fault that cannot be reproduced could not be found. |
| Serilog as the only logging library | It covers logs but not traces or metrics. |
| A vendor's SDK instead of OpenTelemetry | It ties the code to one backend. |
| A log statement in every handler | The pipeline already records each use case once. |
| Interpolated log messages | They lose their structure and allocate even when the level is off. |

## Consequences

```meta
```

- Switching Application Insights on needs an Azure resource in the user's own subscription.
- Feature code logs little. What it does log needs a declaration per message.
- The local log leaves out amounts too, so it can be attached to an issue.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| Application Insights in every deployed environment | An opt-in, limited to an allow-list of fields | Sending anything off the PC is the user's choice. |
| Nothing for an installed application | A small rolling log on the PC | The user can then see a failure without a cloud account. |
| Alert rules, deployed with the application, that open a GitHub issue | None | The one user sees the failure. |
| Sampling, daily caps, and retention | None | One user's volume needs none. |
| Health endpoints and service discovery | None | Finance is no service. |
| The mapping from a `Failure` to an HTTP answer in ServiceDefaults | None | Finance has no HTTP answers. |
| The metrics of an outbox | None | [Messaging](0008-messaging.md) has no outbox. |
| `IMetrics` and `AddMetrics<T>()` in ServiceDefaults | In `Finance.Core` | A module does not reference ServiceDefaults. |

## How to Apply

```meta
```

| Destination | When | What it gets |
| --- | --- | --- |
| Aspire dashboard | Under the AppHost only | Every signal |
| Local log file | Always, in an installed copy | A small rolling log in local application data, outside OneDrive |
| Application Insights | Only after the user switches it on | The fields on the allow-list |

### What May Leave the PC

Application Insights gets only these fields, and an exporter filter drops the rest:

- use case
- rule id
- error code
- duration
- application version
- exception type and stack trace, without the exception's message

A parser or a rule may put an amount or a bank line in an exception's message, so the message stays.
A leak test runs the use cases with made-up amounts and names. It fails when one of them appears in
the exported signals.

### Logging

- The pipeline gives each use case its span, its log scope, and its refusal log.
- A step the pipeline cannot see, such as a page of bunq payments, is logged with a `[LoggerMessage]`
  source-generated method. It carries the ids and the reason, never a bank line.
- The local log holds `Information` and up. `Debug` goes to the Aspire dashboard only.
- No signal carries a request body, a file's content, or another large payload. An id points to it.

### ServiceDefaults

`Finance.ServiceDefaults` is the one place that wires telemetry and HTTP resilience:

| Concern | What it wires |
| --- | --- |
| Telemetry | OpenTelemetry logs, traces, and metrics, each exporter switched on by where Finance runs |
| Use-case spans | The `ActivitySource` of the handler pipeline, by its name `JSdotNet.Handlers` |
| Module signals | Every `ActivitySource` and `Meter` whose name starts with `Finance` |
| Local log | The rolling file of an installed copy |
| Leaving the PC | The filter with the allow-list, in front of Application Insights |
| Resilience | The standard handler on every `HttpClient`, per [Resilience](0013-resilience.md) |

It references no module and holds nothing of the domain. No other project configures an exporter.

### Metrics

A module's own measurements sit in one metrics class per area, never in the code that measures. The names
below are an example:

```csharp
// Finance.Banking/Imports/ImportMetrics.cs
public sealed class ImportMetrics : IMetrics
{
    public const string MeterName = "Finance.Banking.Imports";

    private readonly Counter<long> _finished;

    public ImportMetrics(IMeterFactory meters) =>
        _finished = meters.Create(MeterName)
            .CreateCounter<long>("banking.imports.finished", description: "Imports that ended");

    public void Finished(string source) =>
        _finished.Add(1, new KeyValuePair<string, object?>("source", source));
}

services.AddMetrics<ImportMetrics>(); // in AddBankingModule
```

- The class creates its `Meter` and every instrument once, in its constructor.
- A caller calls a method named for what happened, never an instrument.
- A meter's name starts with `Finance`, so ServiceDefaults exports it without a registration of its own.
  An instrument is named `{module}.{area}.{measure}`, in lowercase with dots.
- `AddMetrics<T>()` registers the class as a singleton and creates it at start.
- An instrument that reads a value when it is collected opens its own scope for that.
- No measurement holds an amount.

### Further Reading

- [Aspire service defaults](https://aspire.dev/fundamentals/service-defaults/)
- [Compile-time logging source generation](https://learn.microsoft.com/dotnet/core/extensions/logger-message-generator)

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0012. Was 0005. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: a local rolling log, and Application Insights as an opt-in with an allow-list of fields. It was rejected before. | The owner wants to see faults of the installed application, and the allow-list keeps financial data on the PC. |
| 2026-10-08 | Proposed: OpenTelemetry through `Finance.ServiceDefaults`, exported over OTLP only under the AppHost, with no financial values in telemetry. | Adopted from the organization's former ADR 0010 (OpenTelemetry), as Backlog applies it. |
