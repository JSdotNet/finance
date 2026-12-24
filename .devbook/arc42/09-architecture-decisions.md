# 09. Architecture Decisions

```meta
related: [.devbook/arc42/adr/README.md]
```

Finance starts from the organization's default decisions and keeps their numbers. The
[index](adr/README.md) lists every concern with its standing choice; this chapter does not restate
them.

## Compared with the Defaults

```meta
related: [.devbook/arc42/adr/README.md, .devbook/arc42/building-blocks/README.md]
```

The defaults live in
[`JSdotNet/app-defaults`](https://github.com/JSdotNet/app-defaults/tree/main/defaults/arc42/adr) and
were read on 2026-12-24. The details are in each record, under "Compared with the Default".

| Default | In Finance | Main change |
| --- | --- | --- |
| [0001](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0001-platform-and-build.md) Platform and Build | [As written](adr/0001-platform-and-build.md) | Adds the Windows target and `Finance.slnx` |
| [0002](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0002-package-management.md) Package Management | [As written](adr/0002-package-management.md) | The publish-age exception lists `JSdotNet.*` only |
| [0003](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0003-aspire-configuration-and-infrastructure.md) Aspire, Configuration and Infrastructure | [Adapted](adr/0003-aspire-configuration-and-infrastructure.md) | Development only; no deployment, Bicep, or managed identity |
| [0004](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0004-solution-structure.md) Solution Structure | [Adapted](adr/0004-solution-structure.md) | No Api, web, migration, or event projects; adds a shared kernel for Money |
| [0005](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0005-persistence.md) Persistence | [Replaced](adr/0005-persistence.md) | JSON files instead of EF Core; no concurrency token |
| [0005a](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0005a-shared-transaction-across-modules.md) Shared Transaction Across Modules | [Proposed](adr/0005-persistence.md#proposed) | One file save across modules instead of one database transaction |
| [0006](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0006-domain-layer.md) Domain Layer | [Adapted](adr/0006-domain-layer.md) | A named rule only for what refuses a change; table tests for calculations |
| [0006a](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0006a-immutable-domain-layer.md) Immutable Domain Layer | [Proposed](adr/0006-domain-layer.md#proposed) | On trial from the first module; no expected version and no EF Core mapping |
| [0007](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0007-application-layer.md) Application Layer | [Adapted](adr/0007-application-layer.md) | No HTTP edge; commands run one at a time |
| [0008](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0008-messaging.md) Messaging | [Adapted](adr/0008-messaging.md) | Only the change notices, in process |
| [0009](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0009-http-api.md) HTTP API | Skipped | The only client runs in the same process |
| [0010](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0010-frontend.md) Frontend | [Adapted](adr/0010-frontend.md) | The Windows host only; components call handlers instead of HTTP clients |
| [0011](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0011-security.md) Security | [Adapted](adr/0011-security.md) | No sign-in, policies, or rate limits; Windows data protection for secrets |
| [0012](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0012-observability.md) Observability | [Adapted](adr/0012-observability.md) | Adds a local log; Application Insights is an opt-in; no alerts or caps |
| [0013](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0013-resilience.md) Resilience | [Adapted](adr/0013-resilience.md) | Three online adapters; no retry on bunq's setup calls; still a draft in the defaults |
| [0014](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0014-testing.md) Testing | [Adapted](adr/0014-testing.md) | A temporary folder instead of containers; Playwright on the Windows application |
| [0015](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0015-scripts.md) Scripts | [As written](adr/0015-scripts.md) | Leaves out the deployment example |
| [0016](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0016-setting-up-mcp.md) Setting Up MCP | [Adapted](adr/0016-setting-up-mcp.md) | In the desktop application, on this PC only, without OAuth |
| [0017](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0017-agents-in-applications.md) Agents in Applications | Skipped | Finance runs no agent of its own |
| [0019](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0019-generated-c4-model.md) Generated C4 Model | [As written](adr/0019-generated-c4-model.md) | Drawn by hand until the first projects exist |

Two records have no default: [Bank Connections](adr/0020-bank-connections.md) and
[Packaging and Release](adr/0021-packaging-and-release.md). Packaging and storage in files are
candidates for one, because any local-first desktop application meets them.
