# 02. Constraints

```meta
related: [.devbook/arc42/04-solution-strategy.md]
```

No feature reopens the boundaries below.

## Technical Constraints

```meta
related: [.devbook/arc42/adr/0001-desktop-stack.md, .devbook/arc42/adr/0002-storage.md, .devbook/arc42/adr/0008-runtime.md, .devbook/arc42/adr/0006-orchestration.md]
```

| Constraint | Implication |
| --- | --- |
| Windows only | The application targets Windows desktops. No macOS, Linux, mobile, or browser release is planned. |
| .NET stack | The application, its libraries, and its tests are .NET. See [desktop stack](adr/0001-desktop-stack.md) and [runtime](adr/0008-runtime.md). |
| Aspire starts the repository | In development an AppHost starts the application and ServiceDefaults wires its telemetry. See [orchestration](adr/0006-orchestration.md). |
| No server side | Finance hosts nothing on a network. It has no web API, database server, or sync service. Its MCP server answers this PC only. |
| Files are the store | The records are JSON files in a folder under the user's OneDrive, as [the storage record](adr/0002-storage.md) sets out. |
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
