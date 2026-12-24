# C4 Generator

```meta
c4: [harness.c4generator]
related: [.devbook/arc42/adr/0019-generated-c4-model.md, .devbook/arc42/05-building-block-view.md#generated-model, .devbook/tech/tooling.md#jsdotnetgeneratorsc4]
```

`JSdotNet.Generators.C4` is the tool that writes the container, component, and code levels of
Finance's C4 model from its code.

## Compared with the Default

```meta
```

Adapted from the organization's [building block](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/building-blocks/c4-generator.md). The tool is used as written. Only Finance's input differs:

- The container map has one application and no Api, database, or migration runner.
- The data folder is no AppHost resource, so it stays in the hand-written workspace.

## Interfaces

```meta
```

| Command | Reads | Writes to `.devbook/arc42/c4/generated/` |
| --- | --- | --- |
| `jsdotnet-c4 containers` | The AppHost's resources and the container map | The container level |
| `jsdotnet-c4 components` | The project references, `<Description>`, and `<C4Tags>` | `components.dsl` |
| `jsdotnet-c4 code` | The domain types | One Mermaid diagram per component |

`--check` writes nothing and fails when a generated file is out of date.

## Integration

```meta
```

The `c4-containers`, `c4-components`, and `c4-code` skills run the tool through `dnx`, so Finance
installs nothing. Finance keeps these up to date for it:

- a `<Description>` on every production project except a `Contracts` project
- `<C4Tags>` on each module's main project
- the `c4` and `code` fields of each context's `context.md` and of each building block
- the aliases of every aggregate, entity, and value object in `domain/`

### The Container Map

`.devbook/arc42/c4/aspire-map.json` maps each AppHost resource to its container. It comes with the
first projects:

```json
{
  "drop": ["*-browser-logs"],
  "resources": {
    "app":           { "element": "finance.app", "name": "Finance desktop application", "description": "The one executable the user runs.", "technology": ".NET MAUI Blazor Hybrid" },
    "bunq":          { "element": "harness.standins", "name": "Source stand-ins", "description": "Answer like the online sources, from scripted cases.", "technology": "ASP.NET Core" },
    "crypto-prices": { "element": "harness.standins" },
    "cbs":           { "element": "harness.standins" }
  }
}
```

## Dependencies

```meta
```

| Direction | What | Through |
| --- | --- | --- |
| Uses it | `workspace.dsl` | `!include` of the generated files |
| Uses it | [CI/CD Pipeline](ci-cd-pipeline.md) | `--check` on the component and code levels |
| It needs | [The AppHost](../adr/0003-aspire-configuration-and-infrastructure.md#apphost) | A run, for the container level |
| It needs | [Domain Rules](domain-rules.md) | The base types, for the code level |
