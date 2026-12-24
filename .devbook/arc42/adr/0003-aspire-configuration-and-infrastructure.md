# Aspire, Configuration and Infrastructure

```meta
date: 2026-12-24
related: [.devbook/arc42/05-building-block-view.md#development-harness, .devbook/arc42/07-deployment-view.md#development, .devbook/arc42/08-crosscutting-concepts.md#configuration, .devbook/arc42/adr/0010-frontend.md, .devbook/arc42/adr/0012-observability.md]
```

Aspire is mandatory in development: the AppHost is the one model of what a local run and an
end-to-end test start. Nothing from Aspire ships to the user, and Finance has no infrastructure to
deploy.

## Compared with the Default

```meta
```

Adapted from the organization's [0003: Aspire, Configuration and Infrastructure](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0003-aspire-configuration-and-infrastructure.md):

| Default | Finance |
| --- | --- |
| The AppHost models every environment, up to Azure | Development and tests only |
| `aspire deploy`, generated Bicep, and alert rules | Left out: Finance deploys no service |
| Managed identity and `Azure.Identity` | Left out: no Azure resource to sign in to |
| `JSdotNet.Aspire.Hosting` for databases and monitoring | Left out: Finance has neither |
| Tokens protected with ASP.NET Core Data Protection | Windows data protection, per [Security](0011-security.md) |
| Projects added with `AddDotnetProject` | The same, and the application with `AddMauiProject` |

## Why

```meta
```

- One command starts the application, its dashboard, and a stand-in for each online source.
- People, tests, and agents then use the same model and the same `aspire` commands.
- A development run never calls bunq, the crypto price service, or CBS.
- Validated options stop a wrong configuration at start.
- The installed application has no services, so production needs nothing to orchestrate.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| A start script or `launchSettings.json` only | It starts the application but no dashboard and no stand-in. |
| `Aspire.AppHost.Sdk` with `AddProject` | Obsolete. With warnings as errors the AppHost would not build. |
| Aspire in production as well | Finance hosts nothing, so Aspire would only add weight. |
| A `ProjectReference` from the AppHost to the application | It would pull the Windows target into the AppHost. |

## Consequences

```meta
```

- `Aspire.Hosting.Maui` is a preview package, so an upgrade can break the AppHost. Nothing the user
  runs depends on it.
- Hot reload uses `dotnet watch` until `aspire run --watch` supports `AddDotnetProject`.

## How to Apply

```meta
```

### AppHost

`Finance.AppHost` is a `Microsoft.NET.Sdk` project. It references `Aspire.Hosting.AppHost`,
`Aspire.Hosting.Dotnet`, and `Aspire.Hosting.Maui`.

```csharp
var builder = DistributedApplication.CreateBuilder(args);

var bunq = builder.AddDotnetProject("bunq", "../../Harness/Finance.Harness.Bunq/Finance.Harness.Bunq.csproj");
var prices = builder.AddDotnetProject("crypto-prices", "../../Harness/Finance.Harness.CryptoPrices/Finance.Harness.CryptoPrices.csproj");
var cbs = builder.AddDotnetProject("cbs", "../../Harness/Finance.Harness.Cbs/Finance.Harness.Cbs.csproj");

builder.AddMauiProject("app", "../../App/Finance.App.Maui/Finance.App.Maui.csproj")
    .AddWindowsDevice()
    .WithReference(bunq).WithReference(prices).WithReference(cbs);

builder.Build().Run();
```

- Projects are added by path, and an obsolete diagnostic is never suppressed.
- The AppHost points Finance at a test data folder outside OneDrive.
- Every port is assigned per run, so parallel runs and worktrees never collide.
- A routine action, such as resetting the test data folder, is an AppHost command and not a script.
- A resource that is added, renamed, or removed changes the
  [container map](../building-blocks/c4-generator.md#the-container-map) in the same pull request.

### Configuration and Secrets

- Configuration binds to options classes with validation. Feature code never reads a raw
  `IConfiguration` key.
- The default relies on `ValidateOnStart()`. Whether MAUI triggers that validation at start is not
  proven yet, so the first project adds a test for it.
- Nothing secret is committed. The stand-ins need no secret, so a development run needs none.
- The secrets of the installed application follow [Security](0011-security.md).

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Takes the number and structure of the organization's record 0003. Was 0006, Orchestration. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: the application joins through `Aspire.Hosting.Maui`, and stand-ins for the online sources run beside it. | Aspire has its own way to start a MAUI application, and Finance now calls online sources. |
| 2026-11-24 | Proposed: Aspire 17, with the AppHost on `Microsoft.NET.Sdk` adding projects through `AddDotnetProject`. | Aspire 17 made the AppHost SDK and `AddProject` obsolete, and the organization's [ADR 0003](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0003-aspire-configuration-and-infrastructure.md) adopted it. |
| 2026-10-08 | Proposed: Aspire in development only, with `Finance.AppHost` and `Finance.ServiceDefaults` and no hard-coded ports. | Adopted from the organization's former ADR 0003 (Aspire for ASP.NET services), as Backlog applies it. |
