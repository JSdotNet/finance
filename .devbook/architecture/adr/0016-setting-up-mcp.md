# Setting Up MCP

```meta
date: 2026-12-24
related: [.devbook/architecture/03-context-and-scope.md#technical-context, .devbook/architecture/06-runtime-view.md#change-the-budget-through-an-agent, .devbook/architecture/08-crosscutting-concepts.md#privacy-and-security, .devbook/architecture/adr/0007-application-layer.md, .devbook/architecture/adr/0011-security.md]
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
- Backlog's running desktop application serves its agents the same way, so its code can be the
  example.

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

- A confirmation makes a tool more complex than one request and one answer.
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
| OAuth 2.1 with an identity provider, PKCE, and Client ID Metadata Documents instead of Dynamic Client Registration | A short-lived token that Finance issues | Finance has no identity provider. |
| The agent and the user each prove who they are, with token exchange (RFC 8693), and no token is passed on | None | Both work on one PC, for one person, and no tool calls another service. |
| Policies per user and agent, and rate limits | None; [the proposal](#proposed) adds a grant per agent | There is one user. |
| An optional gateway in front, which never replaces the server's own checks | None | Finance is not in the cloud. |
| An audit record per call, with a hash of its arguments | A local call log with time, tool, and outcome | The log is for the user, and a hash tells them nothing. |
| A skill that ships with the server, also served as a prompt and a resource | None until the four tools need one | Their descriptions are enough for now. |
| Tasks for long work, and tools with a UI of their own | None in the first release | An import runs within one call, and the screen is already open. |
| Change notifications to the agent | None | The agent reads the budget again when it needs it. |
| `WithMcpServer` in the AppHost | None | The agent finds the server through its own settings. |

## How to Apply

```meta
```

### Shape

- The server uses the official C# SDK 2.x (`ModelContextProtocol`) and stateless Streamable HTTP. It runs and
  is tested through Aspire with the rest of the application.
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

## Proposed

```meta
```

**Grants per Agent.** The standing choice guards the port with an `Origin` check and one token per
registered agent. The proposal adds a grant with scopes per agent and lets the user confirm a change in
Finance's own window. It also listens on the IPv6 address `::1`, and the call log names the agent. The rest of
the standing choice stays.

**For it**

- Any program on the PC can reach a local port, and so can a web page through DNS rebinding. The port is no
  boundary by itself.
- A user runs several agents. Each needs its own limits, and stopping one must not stop the others.

**Rejected**

| Alternative | Why it lost |
| --- | --- |
| A server over standard input and output | One process per agent session is a second writer, or a proxy to the application. |
| No token, because only this PC can call | Every local program could then use every tool. |
| One token for every agent, in the agent's configuration file | It does not show who acts, and it leaks with the file. |
| An OAuth server inside Finance | It rebuilds an identity provider for one user Windows already knows. |

**Consequences**

- Finance needs a screen where the user sees, changes, and withdraws grants.
- Finance writes its own way of handing out tokens, which needs a security review.
- Another program that runs as the same user can still pose as an agent. The grant limits what it reaches,
  and the call log shows it.
- An agent started before Finance may have to reconnect.

**Decided when** the first tool is built.

### Host

- Only `Finance.App.Maui` hosts the endpoint and references `Microsoft.AspNetCore.App`.
- A tool calls the handlers the application already runs. The server composes none of its own.
- It binds to `127.0.0.1` and `::1` only, on one fixed port the user can change. When the port is taken,
  Finance reports it and tries no other, because every agent's registration names the port.
- A development run starts the same endpoint through Aspire. There is no separate web host for it.

### Every Request

```mermaid
flowchart LR
    Call["Request"] --> Origin{"Origin absent or this PC?"}
    Origin -->|"no"| Forbidden["403"]
    Origin -->|"yes"| Token{"Valid token?"}
    Token -->|"no"| Unauthorized["401"]
    Token -->|"yes"| Scope{"Grant has the tool's scope?"}
    Scope -->|"no"| Refused["Refused and logged"]
    Scope -->|"yes"| Handler["Handler, logged"]
```

- The `Origin` check comes first and is never switched off. The MCP specification requires it against DNS
  rebinding.
- Each tool names one scope. A tool that names none is refused to everyone, and `tools/list` leaves out what
  the caller cannot use.

### Grants

- A **grant** belongs to one agent registration and holds its scopes. An agent asks for one, and the user
  allows it in Finance's window. No tool changes the grant of its own caller.
- The agent's configuration file holds no usable secret. The agent gets a short-lived token over a channel
  that Windows limits to the signed-in user, such as a named pipe.
- Withdrawing a grant or changing its scopes takes effect on the next call, not when a token expires.
- What Finance keeps about a grant is protected by Windows data protection, per [Security](0011-security.md).

### Hard to Undo

- The user confirms a destructive tool in Finance's window, not through the agent. This replaces the
  `input_required` round trip for that confirmation.
- The version an agent read is not checked, because Finance [checks no versions](0005-persistence.md).
- The call log is kept on the PC for a fixed time, and the user can read it in Finance. Repeated failed
  tokens are slowed down or locked out.

### Further Reading on the Proposal

- [MCP specification: Streamable HTTP](https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/streamable-http)
