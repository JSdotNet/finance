# 12. Glossary

```meta
related: [.devbook/domain/finance/domain.md, .devbook/architecture/05-building-block-view.md]
```

The ubiquitous language of the `finance` bounded context lives in
[`.devbook/domain/finance/domain.md`](../domain/finance/domain.md), and this glossary does not
repeat it. The user in these chapters is that context's [User](../domain/finance/context.md#user).
Below are only the architecture terms the arc42 chapters use.

## Terms

```meta
```

| Term | Definition |
| --- | --- |
| Local-first | The desktop application owns the data and works fully offline. Nothing it needs sits behind a network call. |
| Data folder | The folder under the user's OneDrive that holds Finance's JSON files. The user picks it on first start. |
| Unit of work | The files one command changes, saved together: all of them or none. |
| Commit marker | The file that lists a save's temporary files. Once it exists, the save counts. |
| Module | The projects of one bounded context: its main project and its `.Contracts`. |
| Building block | A part Finance takes whole instead of writing it, such as a package. |
| Handler | The code that runs one use case, for a screen or an MCP tool. |
| Schema version | The `schemaVersion` number in every data file, which tells Finance how to read and migrate it. |
| Conflict copy | A second copy of a file that OneDrive creates when two PCs changed it before syncing. |
| Files On-Demand | A OneDrive feature that can leave a file online only, until something opens it. |
| AppHost | The Aspire project that starts Finance and its dashboard in development. |
| ServiceDefaults | The project that adds telemetry and HTTP resilience to Finance, and ships inside it. |
| Development harness | What exists only to run and test Finance: the AppHost, Aspire dashboard, source stand-ins, and end-to-end tests. |
| Stand-in | A small program that answers like an online source, from scripted cases. |
| Adapter | The code that translates one outside source's data into a module's own terms. |
| Agent | An AI program the user runs on the same PC, which can call Finance's tools. |
| MCP | Model Context Protocol, through which an agent calls an application's tools. |
| MSIX | Windows' package format for installing an application. |
| WebView2 | Microsoft's embedded Chromium control, in which the Razor UI renders. |
| CDP | Chrome DevTools Protocol. Playwright uses it to drive WebView2. |
| OTLP | OpenTelemetry Protocol, which carries Finance's logs, traces, and metrics to the dashboard. |
