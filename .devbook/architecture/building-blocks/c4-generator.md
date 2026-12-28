# C4 Generator

```meta
c4: [harness.c4generator]
related: [.devbook/architecture/adr/0019-generated-c4-model.md, .devbook/architecture/05-building-block-view.md#generated-model, .devbook/tech/tooling.md#jsdotnetgeneratorsc4]
```

`JSdotNet.Generators.C4` is the tool that writes the container, component, and code levels of
Finance's C4 model from its code.

## Interfaces

```meta
```

| Command | Reads | Writes to `.devbook/architecture/c4/generated/` |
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

- **The projects.** Every production project except a `Contracts` project has a one-line `<Description>`.
  Each module's main project also names its subdomain class in `<C4Tags>`: `Core`, `Supporting`, or
  `Generic`.
- **The chapters.** Each context's `context.md` names its component in `c4` and its source folders in
  `code`. Each building block does the same in its own chapter.
- **The aliases.** Every aggregate, entity, and value object is named in the `aliases` of a chapter in
  `domain/`. The `c4-code` report lists one that is not.
- **The markers.** The base types of `JSdotNet.Domain` carry `IAggregateRoot`, `IEntity`, and
  `IDomainEvent`, which the tool looks for by name. A value object has no marker. The tool draws a
  `record` as one when an aggregate or entity holds it.

A line in a skill's report is a decision for a person in one of these inputs. Nobody edits a generated
file.

### The Container Map

`.devbook/architecture/c4/aspire-map.json` maps each AppHost resource to its container. It is the only
hand-written input of the container level. Resources that share an `element` become one container, and
`drop` leaves resources out. The file comes with the first projects:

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

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| The map covers an API, a database, and a migration runner | One application and the stand-ins | Finance has none of them. |
| Every container comes from the map | The data folder stays in the hand-written workspace | It is no AppHost resource. |
