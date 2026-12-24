# Building Blocks

```meta
index: root
related: [.devbook/arc42/05-building-block-view.md, .devbook/arc42/09-architecture-decisions.md]
```

The parts Finance takes whole from the organization's app defaults instead of writing itself. No code
exists yet, so nothing is wired up.

| Block | Comes as | Gives Finance |
| --- | --- | --- |
| [Results](results.md) | `JSdotNet.Results` | The `Result` union every layer returns |
| [Domain Rules](domain-rules.md) | `JSdotNet.Domain`, `JSdotNet.Domain.Testing` | Base types, named rules, analyzers, and a proof per rule |
| [Validation](validation.md) | `JSdotNet.Validation`, `JSdotNet.Validation.Blazor` | A domain rule checked on a command or form |
| [Handler Pipeline](handler-pipeline.md) | `JSdotNet.Handlers` | Tracing, validation, and errors around every handler |
| [C4 Generator](c4-generator.md) | `JSdotNet.Generators.C4` | The lower levels of the C4 model, from the code |
| [CI/CD Pipeline](ci-cd-pipeline.md) | GitHub Actions workflows | The way from a change to a release |

## Compared with the Default

```meta
```

The organization has eight blocks. Finance leaves two out:

- **Unit of Work and Outbox:** `JSdotNet.UnitOfWork` builds on EF Core. `Finance.Core` holds a file
  unit of work instead, per [Persistence](../adr/0005-persistence.md#unit-of-work). Finance needs no
  outbox.
- **Aspire Hosting:** `JSdotNet.Aspire.Hosting` sets up databases, monitoring, and health checks.
  Finance has none of them.

Each block says what else differs.
