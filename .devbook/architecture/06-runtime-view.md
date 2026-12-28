# 06. Runtime View

```meta
related: [.devbook/architecture/05-building-block-view.md]
```

## Start and Load

```meta
related: [.devbook/architecture/05-building-block-view.md#level-1, .devbook/architecture/08-crosscutting-concepts.md#configuration, .devbook/architecture/11-risks-and-technical-debt.md#risks]
```

![Start and Load](c4:start-and-load)

Finance first reads the data folder's path from local settings, and it asks the user for a
folder only when none is configured. An interrupted save is finished or discarded before anything
loads, per [Persistence](adr/0005-persistence.md#saving-several-files-as-one). Each file's schema version is
checked, and an older file is migrated in memory.

Finance loads every record into memory at start. A single person's finance records stay
small enough for that, and it keeps every later read local and instant.

These cases do not follow the view. None of them overwrites a file:

| Found at start | What the user sees |
| --- | --- |
| The configured folder is missing or not writable | A message with its path, and a choice to retry or pick another folder |
| A file with a newer schema version | A message that this build is too old, and no records |
| A file that cannot be read: online-only while offline, or damaged | A message that names the file, and no records |
| A conflict copy, or another file Finance does not know | Nothing: Finance ignores it |

## Save a Change

```meta
related: [.devbook/architecture/adr/0005-persistence.md, .devbook/architecture/adr/0007-application-layer.md, .devbook/architecture/08-crosscutting-concepts.md#persistence]
```

![Save a Change](c4:save-a-change)

The view shows an edit in Finance; Banking and Budgeting save the same way. The model refuses an
invalid change before anything touches disk. The command's result tells the screen whether to
show Saved or Failed. A crash leaves either every old file or every new one, never a mix.

When a save fails, Finance [keeps the old state in memory](adr/0006-domain-layer.md#storing-an-immutable-aggregate),
so memory never runs ahead of the folder. The edit stays on screen as `Couldn't save`, and Retry
sends the command again, per [Auto-Save](../design/interaction-guidelines.md#auto-save).

Finance does not check whether another PC changed a file.
[Risk R1](11-risks-and-technical-debt.md#risks) says what that can lose.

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

![Fetch from an Online Source](c4:fetch-online-source)

The view shows a refresh of crypto prices; the index and a bunq import run the same way. The call
comes first and the save after it, so a slow source never holds a half-done save open. After an
outage or a refusal nothing is saved: every record stays as it was, and a message says why.

## Development Run with Playwright

```meta
related: [.devbook/architecture/07-deployment-view.md#development, .devbook/architecture/adr/0010-frontend.md]
```

![Development Run with Playwright](c4:development-run)

The [glossary](12-glossary.md#terms) explains OTLP and CDP. A test run points Finance at a test
data folder and at stand-ins for the online sources, never at the real ones. A person can start the AppHost alone as well, to use Finance with
its dashboard.
