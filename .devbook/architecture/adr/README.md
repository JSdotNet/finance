# Architecture Decisions

```meta
index: root
related: [.devbook/architecture/09-architecture-decisions.md]
```

One record per concern, complete in itself. Finance's own concerns follow from 0020. Each record says
where Finance differs from the usual pattern. A record's history starts with the day it was taken over from
the app defaults or written for this repository. A new decision on a concern changes its record and adds a
row there.

| ADR | Concern | Standing choice | Status |
| --- | --- | --- | --- |
| **Solution setup** | | | |
| [0001](0001-platform-and-build.md) | Platform and Build | The newest generally available .NET, and one build policy with every warning an error | accepted |
| [0002](0002-package-management.md) | Package Management | Central versions, lock files, and a 72-hour publish age except for `JSdotNet.*` | accepted |
| [0003](0003-aspire-configuration-and-infrastructure.md) | Aspire, Configuration and Infrastructure | Aspire starts Finance and its stand-ins, in development only | accepted |
| [0004](0004-solution-structure.md) | Solution Structure | A modular monolith with one file per use case and a `.Contracts` project per module | accepted |
| **Persistence to frontend** | | | |
| [0005](0005-persistence.md) | Persistence | JSON files in a OneDrive folder, saved as one unit per command | accepted |
| [0006](0006-domain-layer.md) | Domain Layer | Rich aggregates, with named rules for what refuses a change | accepted |
| [0007](0007-application-layer.md) | Application Layer | One handler per use case in a pipeline, returning a `Result<T>` union | accepted |
| [0008](0008-messaging.md) | Messaging | In-process change notices after a save; no outbox and no integration events | accepted |
| [0010](0010-frontend.md) | Frontend | Blazor components in one MAUI Blazor Hybrid application, styled by design tokens | accepted |
| **Cross-cutting concerns** | | | |
| [0011](0011-security.md) | Security | No sign-in; secrets stay on the PC under Windows data protection | accepted |
| [0012](0012-observability.md) | Observability | OpenTelemetry without financial data, a local log, and Application Insights as an opt-in | accepted |
| [0013](0013-resilience.md) | Resilience | The standard HTTP resilience handler in each online adapter, which retries reads only | accepted |
| [0014](0014-testing.md) | Testing | One C# test set on xUnit v3, with Playwright on the real Windows application | accepted |
| **Remaining** | | | |
| [0015](0015-scripts.md) | Scripts | PowerShell 7 to run commands, a C# file-based app for logic | accepted |
| [0016](0016-setting-up-mcp.md) | Setting Up MCP | The running application serves tools to an agent on the same PC | accepted |
| [0019](0019-generated-c4-model.md) | Generated C4 Model | The C4 levels below the system context are generated from the code | accepted |
| **Finance's own** | | | |
| [0020](0020-bank-connections.md) | Bank Connections | bunq through its API with a personal key, RegioBank through a CSV file | accepted |
| [0021](0021-packaging-and-release.md) | Packaging and Release | A signed MSIX from GitHub Releases, updated through App Installer | accepted |

A proposal beside a standing choice sits in the `Proposed` section of that record:

| Proposal | In | What it changes |
| --- | --- | --- |
| [Shared Save Across Modules](0005-persistence.md#proposed) | 0005 | A step across modules shares one file save |
| [Immutable Domain Layer](0006-domain-layer.md#proposed) | 0006 | A behaviour returns the next state of an immutable aggregate; on trial |
| [Grants per Agent](0016-setting-up-mcp.md#proposed) | 0016 | Each agent gets a grant with scopes, and the user confirms a change in Finance's window |

The numbers 0009, 0017, and 0018 have no record.
[Chapter 09](../09-architecture-decisions.md#concerns-without-a-record) says why.
