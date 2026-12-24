# Generated C4 Model

```meta
date: 2026-12-24
related: [.devbook/arc42/05-building-block-view.md#generated-model, .devbook/arc42/building-blocks/c4-generator.md, .devbook/arc42/building-blocks/ci-cd-pipeline.md, .devbook/arc42/adr/0004-solution-structure.md]
```

A person writes only the system context of the C4 model. The containers, components, and code levels
are generated from the code.

## Why

```meta
```

- A hand-drawn diagram is wrong the first time a project or aggregate changes, and nobody notices.
- The code already holds the facts those levels need: the AppHost's resources, the project
  references, and the domain types.
- CI can compare a generated view with the code and say when they differ.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Diagrams drawn by hand | They drift from the code without a warning. |
| A generated context level | People and outside systems are not in the code. |

## Consequences

```meta
```

- The container map, each `<Description>`, and `<C4Tags>` are upkeep that a hand-drawn model skips.
- Generating needs a restored solution, and the container level starts the AppHost and needs the Aspire
  CLI too.
- A record that an aggregate holds counts as a value object, even one that only carries data. A record
  that nothing holds appears in no diagram.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| The levels below the system context are generated from the start | They are drawn by hand until the first projects exist, and the pull request that adds those replaces them | There is no code to read yet. |
| The generated levels cover the architecture | The runtime and deployment views stay hand-written | The generator does not cover them. |
| `aspire-map.json` covers every container | The data folder stays in the hand-written workspace | It is no AppHost resource. |

## How to Apply

```meta
```

| Level | Written by | From |
| --- | --- | --- |
| System context | A person, in `workspace.dsl` | People, outside systems, and Finance |
| Containers | The `c4-containers` skill | The AppHost's resources, through the container map |
| Components | The `c4-components` skill | The project references, and the `c4` and `code` of each context and building block |
| Code | The `c4-code` skill | The domain types and the records they hold |

- Each repository recipe at `.agents/skills/c4-<level>.md` names the skill of the same name. None of
  the three exists yet; they come with the first project.
- Each skill runs the tool through `dnx`: `dnx JSdotNet.Generators.C4 --yes -- <level>`. The skills come
  with the `app-defaults` plugin, so a session that generates needs that plugin.
- A line in a skill's report is a decision for a person. The answer goes into the code or a chapter,
  never into a generated file.
- CI runs the component and code levels with `--check`, which fails a pull request whose generated file
  is out of date. The container level starts the AppHost, so it runs with
  devbook's `c4-update` instead.
- What Finance writes down for the tool is in
  [C4 Generator](../building-blocks/c4-generator.md).

### Further Reading

- [The C4 model](https://c4model.com/)
- [Structurizr DSL](https://docs.structurizr.com/dsl)

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | A record of its own, with the number and structure of the organization's record 0019. | The choice sat in chapter 05 only. The owner wants the records in line with the app defaults. |
