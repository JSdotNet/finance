# Building Blocks

```meta
index: root
related: [.devbook/architecture/05-building-block-view.md, .devbook/architecture/09-architecture-decisions.md]
```

The parts Finance takes whole instead of writing itself: the `JSdotNet.*` packages, a tool, and the
workflows. No code exists yet, so nothing is wired up. Each block says where Finance differs from the
usual pattern.

| Block | Comes as | Gives Finance |
| --- | --- | --- |
| [Results](results.md) | `JSdotNet.Results` | The `Result` union every layer returns |
| [Domain Rules](domain-rules.md) | `JSdotNet.Domain`, `JSdotNet.Domain.Testing` | Base types, named rules, analyzers, and a proof per rule |
| [Validation](validation.md) | `JSdotNet.Validation`, `JSdotNet.Validation.Blazor` | A domain rule checked on a command or form |
| [Handler Pipeline](handler-pipeline.md) | `JSdotNet.Handlers` | Tracing, validation, and errors around every handler |
| [C4 Generator](c4-generator.md) | `JSdotNet.Generators.C4` | The lower levels of the C4 model, from the code |
| [CI/CD Pipeline](ci-cd-pipeline.md) | GitHub Actions workflows | The way from a change to a release |

## Left Out

```meta
```

| Block | Gives | Why Finance leaves it out |
| --- | --- | --- |
| Unit of Work and Outbox, `JSdotNet.UnitOfWork` | A database transaction per command, and events that survive a crash | It builds on EF Core. `Finance.Core` holds a [file unit of work](../adr/0005-persistence.md#unit-of-work), and nothing needs an outbox. |
| Aspire Hosting, `JSdotNet.Aspire.Hosting` | Databases, monitoring, and health checks in the AppHost | Finance has none of them. |
