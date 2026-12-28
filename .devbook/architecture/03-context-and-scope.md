# 03. Context and Scope

```meta
related: [.devbook/architecture/05-building-block-view.md]
```

Finance's boundary is the desktop application and the data folder it owns. Everything else
is outside it.

## Business Context

```meta
related: [.devbook/architecture/01-introduction-and-goals.md#requirements-overview, .devbook/domain/finance/context.md]
```

![System Context: Finance](c4:business-context)

Finance never calls OneDrive over the network. It reads and writes a local folder, and the
OneDrive client backs that folder up on its own schedule. Finance calls an online source only
when the user asks for its data.

## Technical Context

```meta
related: [.devbook/architecture/07-deployment-view.md, .devbook/architecture/adr/0020-bank-connections.md, .devbook/architecture/adr/0016-setting-up-mcp.md, .devbook/architecture/adr/0012-observability.md]
```

| Neighbour | Channel | What crosses it |
| --- | --- | --- |
| User | Desktop window on Windows | All user interaction. |
| Local file system | Windows file APIs | The JSON files in the data folder. |
| OneDrive client | The same folder on disk | Nothing direct: the client backs the folder up independently of Finance. |
| bunq API | HTTPS | Accounts and payments, read with the user's own API key. See [Bank Connections](adr/0020-bank-connections.md). |
| RegioBank | A CSV file the user picks | The transactions the user exported at the bank. |
| Crypto price service | HTTPS | Out: the names of the assets to price. In: their prices. |
| CBS open data | HTTPS | In: figures of the consumer price index. |
| AI agent on the same PC | Model Context Protocol (MCP) over HTTP on `127.0.0.1` | The four tools of [the MCP record](adr/0016-setting-up-mcp.md). |
| Application Insights | HTTPS, off by default | The fields on the allow-list of [the observability record](adr/0012-observability.md#what-may-leave-the-pc). |

## Out of Scope

```meta
```

These are out of scope:

- A mobile application and a web release.
- An agent or a chat window inside Finance. An agent the user already runs may call Finance's
  tools instead.
- Using one data folder from two PCs, or a warning when that happens.
- Choosing the crypto price service. The architecture fixes only that an adapter hides it.
- A cloud service of Finance's own, or a copy of the data outside the data folder.
