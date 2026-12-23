# 09. Architecture Decisions

```meta
related: [.devbook/arc42/adr/README.md]
```

Finance records one decision per concern under [`adr/`](adr/README.md). That index lists every
concern with its standing choice; this chapter does not restate them.

## Organization Decisions

```meta
related: [.devbook/arc42/adr/README.md, .devbook/arc42/05-building-block-view.md#generated-model]
```

The organization's default decisions live in
[`JSdotNet/app-defaults`](https://github.com/JSdotNet/app-defaults/tree/main/defaults/arc42/adr).
This table says how each one applies to Finance, checked on 2026-12-23.

| Organization decision | In Finance | Recorded in |
| --- | --- | --- |
| [0001: Platform and Build](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0001-platform-and-build.md) | As written | [Runtime](adr/0008-runtime.md) |
| [0002: Package Management](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0002-package-management.md) | As written | [Package management](adr/0007-package-management.md) |
| [0003: Aspire, Configuration and Infrastructure](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0003-aspire-configuration-and-infrastructure.md) | Development only | [Orchestration](adr/0006-orchestration.md) |
| [0004: Solution Structure](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0004-solution-structure.md) | Without Api and migration projects | [Modularity](adr/0004-modularity.md) |
| [0005: Persistence](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0005-persistence.md) | Replaced by JSON files | [Storage](adr/0002-storage.md) |
| [0006: Domain Layer](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0006-domain-layer.md) | Named rules only for refusals | [Domain layer](adr/0014-domain-layer.md) |
| [0006a: Immutable Domain Layer](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0006a-immutable-domain-layer.md) | On trial | [Domain layer](adr/0014-domain-layer.md) |
| [0007: Application Layer](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0007-application-layer.md) | Without the HTTP edge | [Application layer](adr/0013-application-layer.md), [Error handling](adr/0003-error-handling.md) |
| [0008: Messaging](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0008-messaging.md) | In-process change notices only | [Application layer](adr/0013-application-layer.md) |
| [0010: Frontend](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0010-frontend.md) | The MAUI host only | [Desktop stack](adr/0001-desktop-stack.md), [Styling](adr/0010-styling.md) |
| [0011: Security](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0011-security.md) | Secrets under DPAPI; no sign-in | [Privacy and Security](08-crosscutting-concepts.md#privacy-and-security) |
| [0012: Observability](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0012-observability.md) | Local log, cloud as an opt-in, no alerts | [Observability](adr/0005-observability.md) |
| [0013: Resilience](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0013-resilience.md) | In the online adapters | [External Integration](08-crosscutting-concepts.md#external-integration) |
| [0014: Testing](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0014-testing.md) | Without containers; on the Windows application | [Test stack](adr/0011-test-stack.md) |
| [0015: Scripts](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0015-scripts.md) | As written | [Scripting](adr/0009-scripting.md) |
| [0016: Setting Up MCP](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0016-setting-up-mcp.md) | In the desktop application, without OAuth | [MCP server](adr/0015-mcp-server.md) |
| [0019: Generated C4 Model](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0019-generated-c4-model.md) | As written | [Generated Model](05-building-block-view.md#generated-model) |

Three do not apply now:

- [0005a: Shared Transaction Across Modules](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0005a-shared-transaction-across-modules.md): Finance has no
  database. The file unit of work covers a save across modules.
- [0009: HTTP API](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0009-http-api.md): the only client runs in the same process.
- [0017: Agents in Applications](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0017-agents-in-applications.md): Finance runs no agent of its own.

[Packaging and release](adr/0016-packaging-and-release.md) and storage in files have no
organization default. They are candidates for one, because any local-first desktop application
meets them.
