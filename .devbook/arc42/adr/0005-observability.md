# Observability

```meta
date: 2026-12-23
related: [.devbook/arc42/08-crosscutting-concepts.md#observability, .devbook/arc42/adr/0006-orchestration.md, .devbook/arc42/adr/0013-application-layer.md, .devbook/arc42/07-deployment-view.md#production]
```

Finance uses OpenTelemetry for logs, traces, and metrics, wired once in
`Finance.ServiceDefaults`. No signal carries financial data. Where the signals go depends on how
Finance runs:

| Destination | When | What it gets |
| --- | --- | --- |
| Aspire dashboard | Under the AppHost only | Every signal |
| Local log file | Always, in an installed copy | A small rolling log in local application data, outside OneDrive |
| Application Insights | Only after the user switches it on | The fields on the allow-list below |

## Why

```meta
```

- OpenTelemetry is one vendor-neutral standard for all three signals, so Finance needs no
  separate library per signal.
- The [handler pipeline](0013-application-layer.md) records each use case once, in the same
  shape, so a handler does not log its own start, end, or failure.
- The pipeline logs the rule that refused and never the command, so no amount reaches a log that
  way.
- A failure in the installed application needs a trace the user can open without a cloud account.
  The local log is that trace.
- Application Insights shows a fault without the user having to look for a file. It leaves the
  PC, so it is off until the user chooses it.
- What feature code logs beyond the pipeline is a `[LoggerMessage]` method, so the fields of a
  message are named and reviewable.

## What May Leave the PC

```meta
```

Application Insights gets only these fields, and an exporter filter drops the rest:

- use case
- rule id
- error code
- duration
- application version
- exception type and stack trace, without the exception's message

An exception's message is left out because a parser or a rule may put an amount or a bank line
in it. A leak test runs the use cases with made-up amounts and names, and fails when one of them
appears in the exported signals.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Application Insights on by default | Finance's data is private, so sending anything off the PC is the user's choice. |
| A block-list of financial fields | A new field would leak until someone thinks of it. An allow-list fails safe. |
| No diagnostics in an installed copy | A fault the user cannot reproduce could then not be found. |
| Serilog as the only logging library | It covers logs but not traces or metrics, and the Aspire dashboard reads OpenTelemetry natively. |
| Azure Monitor alerts that open an issue, as the organization's default has | They watch a service for many users. Finance has one user, who sees the failure. |

## Consequences

```meta
```

- Switching Application Insights on needs an Azure resource in the user's own subscription. It
  stays outside [the goal of low operating cost](../01-introduction-and-goals.md#quality-goals),
  which the default setup meets.
- The local log also leaves out amounts, so it can be attached to an issue.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-23 | Proposed: a local rolling log, and Application Insights as an opt-in with an allow-list of fields. It was rejected before. | The owner wants to see faults of the installed application, and the allow-list keeps financial data on the PC. |
| 2026-10-08 | Proposed: OpenTelemetry through `Finance.ServiceDefaults`, exported over OTLP only under the AppHost, with no financial values in telemetry. | Adopted from the organization's former ADR 0010 (OpenTelemetry), as Backlog applies it. |
