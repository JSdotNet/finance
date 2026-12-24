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

## Why

```meta
```

- The user wants to import and budget by talking to an agent, from the start.
- The application holds all records in memory and is the only writer, per
  [Persistence](0005-persistence.md). A server that wrote the files itself would break that.
- A tool that calls the screen's handler gets the same rules and the same undo.
- A stateless server holds no connection open, so an agent can come and go.
- The MCP specification deprecates Roots, Sampling, and Logging, so the server is built without them.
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
| A server that keeps a stream open per agent | It ties the agent to one run of the application. |
| One shared key for every agent | It cannot be withdrawn for one agent. |
| Roots, Sampling, and MCP Logging | The specification deprecates them, and Finance needs no files or model of the agent. |
| OAuth | Finance has no identity provider. |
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

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| The server runs in a web host, reachable over the network | It runs in the desktop application, on this PC only | Finance has no web host. |
| OAuth 2.1 with an identity provider | A short-lived token that Finance issues | Finance has no identity provider. |
| The agent and the user each prove who they are, with token exchange | None | Both work on one PC, for one person. |
| Policies per user and agent, and rate limits | None | There is one user. |
| An audit record per call, with a hash of its arguments | A local call log with time, tool, and outcome | The log is for the user, and a hash tells them nothing. |
| A skill that ships with the server, also served as a prompt and a resource | None until the four tools need one | Their descriptions are enough for now. |
| Tasks for long work, and tools with a UI of their own | None in the first release | An import runs within one call, and the screen is already open. |
| Change notifications to the agent | None | The agent reads the budget again when it needs it. |
| `WithMcpServer` in the AppHost | None | The agent finds the server through its own settings. |

## How to Apply

```meta
```

### Shape

- The server uses the official C# SDK (`ModelContextProtocol`) and stateless Streamable HTTP.
- An action is a tool. Read-only data may become a resource and a fixed workflow a prompt. The first
  release needs only tools.
- A tool's description stays short and says what it changes.
- A question or a confirmation is an `input_required` round trip. No call holds a stream open while it
  waits.

### The First Tools

| First tool | Changes data | Returns to the agent |
| --- | --- | --- |
| Preview an import of bank lines or a budget workbook | No | Counts of what is new, skipped, and unfiled |
| Run that import | Yes, after confirmation | The same counts |
| Read the budget of a year | No | Category names and planned amounts |
| Adjust one monthly amount | Yes, after confirmation | The changed amount |

### Rules for a Tool

- It sits in the file of its use case, as a nested `Tool` class. It maps its arguments to the command and
  calls that one handler, per [A Use Case](0004-solution-structure.md#a-use-case).
- The [handler pipeline](../building-blocks/handler-pipeline.md) traces and validates the call like any
  other.
- A failure goes back as an error with its code and message, per
  [Results](../building-blocks/results.md#from-errortype-to-an-answer).
- It is marked read-only or destructive. A destructive tool asks for confirmation through an
  `input_required` round trip before it runs.
- Every call is written to a local call log: the time, the tool, and the outcome.

### Guarding the Local Port

Another program or a web page on the same PC could try the port. Two checks stop it:

- The server refuses a request whose `Origin` is not this PC, which stops a web page.
- Every call carries a short-lived token that Finance issued to an agent the user registered.

### Further Reading

- [MCP specification 2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28)
- [MCP C# SDK](https://github.com/modelcontextprotocol/csharp-sdk)

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0016. Was 0015, MCP Server. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: an MCP server in the running application, over HTTP on this PC only, with four tools for importing and budgeting. | The owner wants to import and change the budget through an agent from the start, and accepts that planned amounts reach its model provider. |
