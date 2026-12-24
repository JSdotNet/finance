# Setting Up MCP

```meta
date: 2026-12-24
related: [.devbook/arc42/03-context-and-scope.md#technical-context, .devbook/arc42/06-runtime-view.md#change-the-budget-through-an-agent, .devbook/arc42/08-crosscutting-concepts.md#privacy-and-security, .devbook/arc42/adr/0007-application-layer.md, .devbook/arc42/adr/0011-security.md]
c4: [finance.app.mcp, agent]
c4-touches: [finance.app.banking, finance.app.budgeting]
```

The running Finance application is an MCP server from the first release, for an AI agent on the same
PC. MCP is the Model Context Protocol, which agents use to call an application's tools. The server
speaks stateless Streamable HTTP on `127.0.0.1` only, and every change asks the user to confirm.

## Compared with the Default

```meta
```

Adapted from the organization's [0016: Setting Up MCP](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0016-setting-up-mcp.md):

| Default | Finance |
| --- | --- |
| Hosted in the Api, reachable over the network | Hosted in the desktop application, on this PC only |
| OAuth 2.1 with an identity provider | A short-lived token that Finance issues |
| Two identities, with token exchange | Left out: the agent and the user share one PC |
| Rate limits per user and agent | Left out: one user |
| An audit record per call | A local call log |
| A skill shipped with the server | Left out until the four tools need one |

Stateless HTTP, one tool per handler, read-only and destructive marks, and confirmation are as
written.

## Why

```meta
```

- The user wants to import and budget by talking to an agent, from the start.
- The application holds all records in memory and is the only writer, per
  [Persistence](0005-persistence.md). A server that wrote the files itself would break that.
- A tool that calls the screen's handler gets the same rules and the same undo.
- What a tool returns goes to the agent's model provider. The owner accepts that for category names
  and planned amounts. A bank line says far more, so no tool returns one.
- Backlog's [ADR 0012](https://github.com/JSdotNet/Backlog/blob/main/.devbook/arc42/adr/0012-backlog-is-an-mcp-server-inside-the-desktop-app.md)
  serves its agents the same way, so its code can be the example.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| A server that reads and writes the data files itself | Two writers on one folder, and the open application shows old records. |
| A small program the agent starts, over a named pipe | One more program to build, package, and keep in step. |
| MCP later, after the screens | A tool costs little once the handler exists. |
| OAuth, the default | Finance has no identity provider. |
| Tools that return bank lines | They would send the user's spending to a model provider. |

## Consequences

```meta
```

- The tools work only while Finance is open. When it is closed the agent cannot connect, and nothing
  is queued.
- [The privacy goal](../01-introduction-and-goals.md#quality-goals) names the exception: planned
  amounts and category names reach the provider of the user's agent.
- [Budgeting](../../domain/budgeting/context.md) says that only the person changes a budget. The
  confirmation keeps that true, and the rule's wording still has to say so.
- [Budgeting](../../domain/budgeting/context.md) has no requirement yet for a budget from a workbook.
  That tool waits for one.

## How to Apply

```meta
```

| First tool | Changes data | Returns to the agent |
| --- | --- | --- |
| Preview an import of bank lines or a budget workbook | No | Counts of what is new, skipped, and unfiled |
| Run that import | Yes, after confirmation | The same counts |
| Read the budget of a year | No | Category names and planned amounts |
| Adjust one monthly amount | Yes, after confirmation | The changed amount |

### Rules for a Tool

- It sits in the file of its use case, as a nested `Tool` class, and calls that one handler.
- It is marked read-only or destructive. A destructive tool asks for confirmation through an
  `input_required` round trip before it runs.
- Every call is written to a local call log: the time, the tool, and the outcome.

### Guarding the Local Port

Another program or a web page on the same PC could try the port. Two checks stop it:

- The server refuses a request whose `Origin` is not this PC, which stops a web page.
- Every call carries a short-lived token that Finance issued to an agent the user registered.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Takes the number and structure of the organization's record 0016. Was 0015, MCP Server. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: an MCP server in the running application, over HTTP on this PC only, with four tools for importing and budgeting. | The owner wants to import and change the budget through an agent from the start, and accepts that planned amounts reach its model provider. |
