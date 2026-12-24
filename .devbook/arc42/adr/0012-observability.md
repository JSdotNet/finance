# Observability

```meta
date: 2026-12-24
related: [.devbook/arc42/08-crosscutting-concepts.md#observability, .devbook/arc42/08-crosscutting-concepts.md#privacy-and-security, .devbook/arc42/adr/0003-aspire-configuration-and-infrastructure.md, .devbook/arc42/adr/0007-application-layer.md, .devbook/arc42/07-deployment-view.md#production]
```

Finance emits OpenTelemetry logs, traces, and metrics, wired once in `Finance.ServiceDefaults`. The
handler pipeline traces and logs every use case. No signal carries financial data, and nothing leaves
the PC unless the user switches it on.

## Compared with the Default

```meta
```

Adapted from the organization's [0012: Observability](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0012-observability.md):

| Default | Finance |
| --- | --- |
| Application Insights in every deployed environment | An opt-in, limited to an allow-list of fields |
| Nothing for an installed application | A small rolling log on the PC |
| Alert rules that open a GitHub issue | Left out: the one user sees the failure |
| Sampling, daily caps, and retention | Left out: one user's volume needs none |
| Health endpoints and service discovery | Left out: Finance is no service |
| `ToProblem()` in ServiceDefaults | Left out: Finance has no HTTP answers |

`[LoggerMessage]`, the pipeline's spans, and the metrics classes are as written.

## Why

```meta
```

- One vendor-neutral standard covers all three signals.
- The [handler pipeline](../building-blocks/handler-pipeline.md#interfaces) records each use case
  once, in the same shape. A handler does not log its own start, end, or failure.
- The pipeline logs the rule that refused and never the command, so no amount reaches a log that
  way.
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
| Interpolated log messages | They lose their structure and allocate even when the level is off. |

## Consequences

```meta
```

- Switching Application Insights on needs an Azure resource in the user's own subscription.
- The local log leaves out amounts too, so it can be attached to an issue.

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

### ServiceDefaults

`Finance.ServiceDefaults` wires the exporters, the pipeline's `ActivitySource`, every module's meter,
and the resilience handler of [Resilience](0013-resilience.md). It references no module.

### Metrics

- A module's measurements sit in one `IMetrics` class per area, registered with `AddMetrics<T>()`.
- A caller calls a method named for what happened, never an instrument.
- A meter's name starts with `Finance`, and an instrument is named `{module}.{area}.{measure}`.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Takes the number and structure of the organization's record 0012. Was 0005. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: a local rolling log, and Application Insights as an opt-in with an allow-list of fields. It was rejected before. | The owner wants to see faults of the installed application, and the allow-list keeps financial data on the PC. |
| 2026-10-08 | Proposed: OpenTelemetry through `Finance.ServiceDefaults`, exported over OTLP only under the AppHost, with no financial values in telemetry. | Adopted from the organization's former ADR 0010 (OpenTelemetry), as Backlog applies it. |
