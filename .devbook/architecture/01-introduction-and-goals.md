# 01. Introduction and Goals

```meta
related: [.devbook/domain/finance/context.md, .devbook/architecture/10-quality-requirements.md]
```

Finance is a personal finance application for one person. It runs as a single Windows
desktop application and keeps its data as JSON files in a folder under that person's
OneDrive. OneDrive's own client backs those files up, so Finance itself has no server and no
sync service.

The overriding architectural driver is local-first, as
[12. Glossary](12-glossary.md#terms) defines it: the desktop application works fully offline
and owns its data.

## Requirements Overview

```meta
related: [.devbook/architecture/05-building-block-view.md, .devbook/domain/finance/context.md, .devbook/domain/banking/context.md, .devbook/domain/budgeting/context.md]
```

Finance models three bounded contexts: [`finance`](../domain/finance/context.md),
[`banking`](../domain/banking/context.md), and [`budgeting`](../domain/budgeting/context.md).
What each covers, and the language it uses, is the authority of its `context.md`; this
chapter does not restate it.

The architecture has to deliver five things:

| Need | What it means for the architecture |
| --- | --- |
| Keep personal finance records | One desktop application reads and writes the records of every bounded context. |
| Own the data locally | The records are plain JSON files the user can see, back up, and keep without Finance. |
| Keep a copy off the PC | OneDrive backs up the data folder. One PC uses that folder, so Finance synchronises nothing. |
| Read outside sources on request | An adapter per source fetches bank lines, crypto prices, or index figures. An outage never blocks local work. |
| Import and budget through an AI agent | The running application is an [MCP server](adr/0016-setting-up-mcp.md) for agents on the same PC. |

[05. Building Block View](05-building-block-view.md#integration-seam) shows where each outside
source attaches.

## Quality Goals

```meta
related: [.devbook/architecture/10-quality-requirements.md]
```

The top quality goals, in priority order:

| # | Quality goal | Motivation |
| --- | --- | --- |
| 1 | Local-first availability | Every workflow on the user's own records works offline. Only fetching from an outside source needs a network. |
| 2 | Data ownership and durability | Records are readable JSON the user controls. A crash or failed write never corrupts them. |
| 3 | Privacy | Financial data stays on the user's disk and in their own OneDrive. [Privacy and Security](08-crosscutting-concepts.md#privacy-and-security) lists the few exceptions. |
| 4 | Testability | A requirement is proved without the UI, and Playwright drives the real application for the few journeys. |
| 5 | Low operating cost | There is nothing to host, pay for, or keep running besides the desktop application. |

[10. Quality Requirements](10-quality-requirements.md) turns these into testable scenarios.

## Stakeholders

```meta
```

| Name | Concern |
| --- | --- |
| ME | The single user and owner. Wants a reliable, private overview of their finances on their own PC. |
| Developer | The same person, working on Finance. Wants one command to start it and an end-to-end test path. |
