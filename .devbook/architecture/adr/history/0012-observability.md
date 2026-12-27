# Observability History

```meta
related: [".devbook/architecture/adr/0012-observability.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0012. Was 0005. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: a local rolling log, and Application Insights as an opt-in with an allow-list of fields. It was rejected before. | The owner wants to see faults of the installed application, and the allow-list keeps financial data on the PC. |
| 2026-10-08 | Proposed: OpenTelemetry through `Finance.ServiceDefaults`, exported over OTLP only under the AppHost, with no financial values in telemetry. | Adopted from the organization's former ADR 0010 (OpenTelemetry), as Backlog applies it. |
