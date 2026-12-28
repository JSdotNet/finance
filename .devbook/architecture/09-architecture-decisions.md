# 09. Architecture Decisions

```meta
related: [.devbook/architecture/adr/README.md]
```

Each record holds the decision on one concern in full. The [index](adr/README.md) adds the standing
choice and the status of each.

| Group | Records |
| --- | --- |
| Solution setup | [0001 Platform and Build](adr/0001-platform-and-build.md)<br>[0002 Package Management](adr/0002-package-management.md)<br>[0003 Aspire, Configuration and Infrastructure](adr/0003-aspire-configuration-and-infrastructure.md)<br>[0004 Solution Structure](adr/0004-solution-structure.md) |
| Persistence to frontend | [0005 Persistence](adr/0005-persistence.md)<br>[0006 Domain Layer](adr/0006-domain-layer.md)<br>[0007 Application Layer](adr/0007-application-layer.md)<br>[0008 Messaging](adr/0008-messaging.md)<br>[0010 Frontend](adr/0010-frontend.md) |
| Cross-cutting concerns | [0011 Security](adr/0011-security.md)<br>[0012 Observability](adr/0012-observability.md)<br>[0013 Resilience](adr/0013-resilience.md)<br>[0014 Testing](adr/0014-testing.md) |
| Remaining | [0015 Scripts](adr/0015-scripts.md)<br>[0016 Setting Up MCP](adr/0016-setting-up-mcp.md)<br>[0019 Generated C4 Model](adr/0019-generated-c4-model.md) |
| Finance's own | [0020 Bank Connections](adr/0020-bank-connections.md)<br>[0021 Packaging and Release](adr/0021-packaging-and-release.md) |

Three records hold a proposal that is still open: a
[shared save across modules](adr/0005-persistence.md#proposed), an
[immutable domain layer](adr/0006-domain-layer.md#proposed), and
[grants per agent](adr/0016-setting-up-mcp.md#proposed).

## Concerns Without a Record

```meta
related: [.devbook/architecture/adr/README.md]
```

| Number | Concern | Why Finance has no record |
| --- | --- | --- |
| 0009 | HTTP API | The screens and the tools for an agent call the handlers in the same process, so nothing needs an API. |
| 0017 | Agents in applications | Finance runs no agent of its own. The user's agent comes in [through the tools](adr/0016-setting-up-mcp.md). |
| 0018 | None | No concern has this number. |

A concern gets its record under its own number once Finance meets it.
