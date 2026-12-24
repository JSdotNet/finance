# Aspire, Configuration and Infrastructure

```meta
date: 2026-12-24
related: [.devbook/arc42/05-building-block-view.md#development-harness, .devbook/arc42/07-deployment-view.md#development, .devbook/arc42/08-crosscutting-concepts.md#configuration, .devbook/arc42/adr/0010-frontend.md, .devbook/arc42/adr/0012-observability.md]
```

Aspire is mandatory in development: the AppHost is the one model of what a local run and an
end-to-end test start. Nothing from Aspire ships to the user, and Finance has no infrastructure to
deploy.

## Why

```meta
```

- A second way to start the parts, such as a script, would drift from the one the tests use.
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
| Docker Compose | It is a second model beside the AppHost, for a set of parts with no container. |
| Aspire in production as well | Finance hosts nothing, so Aspire would only add weight. |
| A `ProjectReference` from the AppHost to the application | It would pull the Windows target into the AppHost. |

## Consequences

```meta
```

- Finance carries an AppHost, although it is one application.
- `Aspire.Hosting.Maui` is a preview package, so an upgrade can break the AppHost. Nothing the user
  runs depends on it.
- Hot reload uses `dotnet watch` until `aspire run --watch` supports `AddDotnetProject`.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| The AppHost models every environment, up to the cloud | Development and tests only | Finance deploys no service. |
| `aspire deploy`, generated Bicep, and alert rules | None | There is no infrastructure to create. |
| Managed identity and `Azure.Identity` | None | Finance signs in to no Azure resource. |
| `JSdotNet.Aspire.Hosting`, with defaults for databases, monitoring, and health checks | Not referenced | Finance has none of these resources. |
| A migration runner that other resources wait for | None | Files are [migrated on load](0005-persistence.md#files). |
| An MCP server beside a resource, and one declared with `WithMcpServer` | None | Finance has no database to inspect, and [its own server](0016-setting-up-mcp.md) runs in the application. |
| `.WithBrowserLogs()` on a web frontend | None | The UI runs in the Windows application. |
| Kept tokens under ASP.NET Core Data Protection | Windows data protection | [Security](0011-security.md) holds the reason. |
| Every project added with `AddDotnetProject` | The application uses `AddMauiProject` | That is Aspire's own way to start a MAUI application. |

## How to Apply

```meta
```

### AppHost

`Finance.AppHost` is the one model of every part a development run needs. It is a plain
`Microsoft.NET.Sdk` project:

```xml
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
  </PropertyGroup>
  <ItemGroup>
    <PackageReference Include="Aspire.Hosting.AppHost" />
    <PackageReference Include="Aspire.Hosting.Dotnet" />
    <PackageReference Include="Aspire.Hosting.Maui" />
  </ItemGroup>
</Project>
```

Its `Program.cs` adds the stand-ins and the application:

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

- Finance follows the newest Aspire release, and each new one is checked against this record.
- Projects are added by path. `Aspire.AppHost.Sdk`, `AddProject`, and `AddCSharpApp` are obsolete, and
  their diagnostics are never suppressed, per [Platform and Build](0001-platform-and-build.md).
- The AppHost points Finance at a test data folder outside OneDrive.
- Every port is assigned per run, so parallel runs and worktrees never collide.
- A routine action, such as resetting the test data folder, is an AppHost command (`WithCommand`) and
  not a script.
- A default that several parts need sits in the AppHost itself. There is no `Aspire.Extensions`
  project.
- A resource that is added, renamed, or removed changes the
  [container map](../building-blocks/c4-generator.md#the-container-map) in the same pull request.

### Configuration and Secrets

- Configuration binds to options classes with validation. Feature code never reads a raw
  `IConfiguration` key.
- Options are validated at start through `ValidateOnStart()`. Whether MAUI triggers that validation is
  not proven yet, so the first project adds a test for it.
- What a development run must set, such as the test data folder, is an Aspire parameter or an
  environment value the AppHost passes on.
- Nothing secret is committed. The stand-ins need no secret, so a development run needs none. If one
  ever does, it is an Aspire parameter set with `aspire secret set`.
- The secrets of the installed application follow [Security](0011-security.md).

### Further Reading

- [What's new in Aspire](https://aspire.dev/whats-new/) and
  [how to upgrade](https://aspire.dev/whats-new/upgrade-aspire/)
- [Aspire .NET MAUI integration](https://aspire.dev/integrations/frameworks/maui/)
- [Options pattern](https://learn.microsoft.com/dotnet/core/extensions/options)

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0003. Was 0006, Orchestration. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: the application joins through `Aspire.Hosting.Maui`, and stand-ins for the online sources run beside it. | Aspire has its own way to start a MAUI application, and Finance now calls online sources. |
| 2026-11-24 | Proposed: Aspire 17, with the AppHost on `Microsoft.NET.Sdk` adding projects through `AddDotnetProject`. | Aspire 17 made the AppHost SDK and `AddProject` obsolete. |
| 2026-10-08 | Proposed: Aspire in development only, with `Finance.AppHost` and `Finance.ServiceDefaults` and no hard-coded ports. | Adopted from the organization's former ADR 0003 (Aspire for ASP.NET services), as Backlog applies it. |
