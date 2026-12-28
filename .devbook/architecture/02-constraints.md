# 02. Constraints

```meta
related: [.devbook/architecture/04-solution-strategy.md]
```

No feature reopens the boundaries below.

## Technical Constraints

```meta
related: [.devbook/architecture/adr/0010-frontend.md, .devbook/architecture/adr/0005-persistence.md, .devbook/architecture/adr/0001-platform-and-build.md, .devbook/architecture/adr/0003-aspire-configuration-and-infrastructure.md]
```

| Constraint | Implication |
| --- | --- |
| Windows only | The application targets Windows desktops. No macOS, Linux, mobile, or browser release is planned. |
| .NET stack | The application, its libraries, and its tests are .NET. See [frontend](adr/0010-frontend.md) and [platform and build](adr/0001-platform-and-build.md). |
| Aspire starts the repository | In development an AppHost starts the application and ServiceDefaults wires its telemetry. See [Aspire, configuration and infrastructure](adr/0003-aspire-configuration-and-infrastructure.md). |
| No server side | Finance hosts nothing on a network. It has no web API, database server, or sync service. Its MCP server answers this PC only. |
| Files are the store | The records are JSON files in a folder under the user's OneDrive, as [the persistence record](adr/0005-persistence.md) sets out. |
| One PC per data folder | One PC uses a data folder, with one running copy of Finance. Finance handles no conflict between PCs. |
| OneDrive is the backup | Copying files off the PC is the OneDrive client's job. Finance never talks to OneDrive's API. |

## Organizational Constraints

```meta
```

| Constraint | Implication |
| --- | --- |
| Single user | Finance serves one person. It has no accounts, roles, sharing, or multi-user conflict handling. |
| Personal project | One person builds and runs Finance, so the architecture favours few moving parts over scale. |
| GitHub hosts the repository | Issues, pull requests, CI, and releases run on GitHub. The repository is public, so it holds no personal data. |
| English names | Code, projects, and the product name are English. Dutch stays only for terms the domain defines. |
