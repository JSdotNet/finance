# 06. Runtime View

```meta
related: [.devbook/architecture/05-building-block-view.md]
```

## Start and Load

```meta
related: [.devbook/architecture/05-building-block-view.md#level-1, .devbook/architecture/08-crosscutting-concepts.md#configuration]
```

![Start and Load](c4:start-and-load)

Finance first reads the data folder's path from local settings, and it asks ME for a folder only
when none is configured. An interrupted save is finished or discarded before anything loads, per
[Persistence](adr/0005-persistence.md#saving-several-files-as-one). Each file's schema version is
checked, and an older file is migrated in memory.

Finance loads every record into memory at start. A single person's finance records stay
small enough for that, and it keeps every later read local and instant. A file with a newer
schema version than the application knows stops the load with a message. An old build
therefore never overwrites data written by a newer one.

## Save a Change

```meta
related: [.devbook/architecture/adr/0005-persistence.md, .devbook/architecture/adr/0007-application-layer.md, .devbook/architecture/08-crosscutting-concepts.md#persistence]
```

![Save a Change](c4:save-a-change)

The view shows an edit in Finance; Banking and Budgeting save the same way. The model refuses an
invalid change before anything touches disk. The command's result tells the screen whether to
show Saved or Failed. A crash leaves either every old file or every new one, never a mix.
Finance does not wait for OneDrive, and works the same when OneDrive is offline or paused.

## Change the Budget Through an Agent

```meta
related: [.devbook/architecture/adr/0016-setting-up-mcp.md, .devbook/domain/budgeting/domain.budget.md#budget]
```

![Change the Budget Through an Agent](c4:change-budget-through-agent)

The tool sends the command the screen would send, so the same rules apply and an open screen
shows the new amount. An import runs the same way, with a preview before the confirmation. When
Finance is closed, the agent cannot connect and nothing is queued.

## Fetch from an Online Source

```meta
related: [.devbook/architecture/08-crosscutting-concepts.md#external-integration, .devbook/architecture/05-building-block-view.md#integration-seam]
```

```mermaid
flowchart LR
    ask["ME asks for data"] --> call["The adapter calls the source"]
    call -->|answer| save["The handler applies and saves it as one unit"]
    call -->|"outage or refusal"| keep["Every record stays as it was, and a message says why"]
```

The call comes first and the save after it, so a slow source never holds a half-done save open.

## Development Run with Playwright

```meta
related: [.devbook/architecture/07-deployment-view.md#development, .devbook/architecture/adr/0010-frontend.md]
```

![Development Run with Playwright](c4:development-run)

OTLP is the OpenTelemetry protocol, and CDP is the Chrome DevTools Protocol that WebView2
exposes. A test run points Finance at a throwaway data folder and at stand-ins for the online
sources, never at the real ones. A person can start the AppHost alone as well, to use Finance with
its dashboard.
