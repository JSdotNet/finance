# 02. Constraints

```meta
related: [.devbook/architecture/01-introduction-and-goals.md#quality-goals, .devbook/architecture/04-solution-strategy.md]
```

These limits come from outside the architecture, and the source of each is named. What Finance
chose within them, such as files as the store, is in [04. Solution Strategy](04-solution-strategy.md).

## Technical Constraints

```meta
related: [.devbook/architecture/adr/0010-frontend.md, .devbook/architecture/adr/0005-persistence.md, .devbook/architecture/adr/0001-platform-and-build.md, .devbook/architecture/adr/0003-aspire-configuration-and-infrastructure.md]
```

| Constraint | Implication | Source |
| --- | --- | --- |
| Windows only | Finance targets Windows desktops. No macOS, Linux, mobile, or browser release is planned. | The user needs [no other platform](adr/0010-frontend.md#where-finance-differs) |
| .NET | The application, its libraries, and its tests are .NET. | App defaults, in [Platform and Build](adr/0001-platform-and-build.md) |
| Aspire starts the repository | An AppHost starts every development run and end-to-end test. | App defaults, in [Aspire](adr/0003-aspire-configuration-and-infrastructure.md) |
| Nothing to host | Finance needs no server, cloud subscription, or sync service of its own. | [Goals 1 and 5](01-introduction-and-goals.md#quality-goals) |
| Records the user can read | The user can open and keep every record without Finance. | [Goal 2](01-introduction-and-goals.md#quality-goals) |
| OneDrive holds the backup | Its client copies the files off the PC. Finance never calls OneDrive's API. | The user's own OneDrive |

## Organizational Constraints

```meta
```

| Constraint | Implication | Source |
| --- | --- | --- |
| Single user | Finance has no accounts, roles, sharing, or multi-user conflict handling. | The [User](../domain/finance/context.md#user) of the domain |
| Personal project | One person builds and runs Finance, so few moving parts matter more than scale. | The user is also the developer |
| JSdotNet app defaults | Each concern starts from the default. Its record states each difference and the reason. | The owner's guidelines, [taken over in full](adr/README.md) |
| GitHub hosts the repository | Issues, pull requests, CI, and releases run there. The repository is public, so it holds no personal data. | Where the repository already is |
| English names | Code, projects, and the product name are English. Dutch stays only for terms the domain defines. | This repository's convention |
