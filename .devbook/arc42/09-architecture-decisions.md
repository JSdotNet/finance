# 09. Architecture Decisions

```meta
related: [.devbook/arc42/adr/README.md]
```

Finance records one decision per concern under [`adr/`](adr/README.md). That index lists every
concern with its standing choice; this chapter does not restate them.

## Organization Decisions

```meta
related: [.devbook/arc42/adr/0008-runtime.md, .devbook/arc42/adr/0006-orchestration.md]
```

The organization's consolidated decisions live in
[`JSdotNet/app-defaults`](https://github.com/JSdotNet/app-defaults/tree/main/defaults/arc42/adr).
These apply to Finance; a Finance record that applies one links it.

| Organization decision | Finance record |
| --- | --- |
| [0001: Platform and Build](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0001-platform-and-build.md) | [Runtime](adr/0008-runtime.md), [Package management](adr/0007-package-management.md), [Scripting](adr/0009-scripting.md) |
| [0002: Aspire, Configuration and Infrastructure](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0002-aspire-configuration-and-infrastructure.md) | [Orchestration](adr/0006-orchestration.md) |
| [0003: Solution Structure](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0003-solution-structure.md) | [Modularity](adr/0004-modularity.md) |
| [0005: Application Layer](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0005-application-layer.md) | [Error handling](adr/0003-error-handling.md) |
| [0007: Observability and Resilience](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0007-observability-and-resilience.md) | [Observability](adr/0005-observability.md) |
| [0009: Frontend](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0009-frontend.md) | [Desktop stack](adr/0001-desktop-stack.md), [Styling](adr/0010-styling.md) |
| [0010: Testing](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0010-testing.md) | [Test stack](adr/0011-test-stack.md) |
| [0013: Agent-Ready Repository](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0013-agent-ready-repository.md) | None yet |

The HTTP API, persistence and messaging, security, MCP, and in-application agent decisions
(0004, 0006, 0008, 0011, 0012) do not apply. Finance hosts no API, keeps no database, has no
users to authenticate, and runs no agent.
