# Orchestration

```meta
date: 2026-12-23
related: [.devbook/arc42/05-building-block-view.md#development-harness, .devbook/arc42/07-deployment-view.md#development, .devbook/arc42/adr/0001-desktop-stack.md, .devbook/arc42/adr/0005-observability.md]
```

Finance uses Aspire 17 in development only. `Finance.AppHost` starts the application and the
Aspire dashboard, and `Finance.ServiceDefaults` carries the shared wiring. Nothing from Aspire
ships to the user. The AppHost is a `Microsoft.NET.Sdk` project that references
`Aspire.Hosting.AppHost` and `Aspire.Hosting.Dotnet`, and adds each project by path with
`AddDotnetProject`, as the organization's
[ADR 0003: Aspire, Configuration and Infrastructure](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0003-aspire-configuration-and-infrastructure.md)
prescribes. The MAUI application joins through `AddMauiProject` and `AddWindowsDevice` of
`Aspire.Hosting.Maui`.

```csharp
var builder = DistributedApplication.CreateBuilder(args);
builder.AddMauiProject("app", "../../App/Finance.App.Maui/Finance.App.Maui.csproj").AddWindowsDevice();
builder.AddDotnetProject("bunq", "../../Harness/Finance.Harness.Bunq/Finance.Harness.Bunq.csproj");
builder.Build().Run();
```

## Why

```meta
```

- One command starts the application, its dashboard, and any test harness beside it, against
  a test data folder outside OneDrive.
- `Finance.ServiceDefaults` has the content of Aspire's service defaults for MAUI, under the name
  every other project uses. The application therefore gets its telemetry and HTTP resilience the
  way a service would, without code of its own.
- Aspire starts a scripted stand-in for each online source, so a development or test run never
  calls bunq, the crypto price service, or CBS.
- Every port is assigned per run, and no project hard-codes one. A developer reads the ports
  from the dashboard or the AppHost output, so parallel runs and worktrees never collide.
- Secrets never go into an Aspire project. They live in user secrets or environment variables.
- The installed application runs without the AppHost. Finance has no services, so production
  needs nothing to orchestrate.
- Aspire 17 makes `Aspire.AppHost.Sdk`, `AddProject`, and `AddCSharpApp` obsolete. Finance has
  no AppHost yet, so it starts on the replacements and has nothing to migrate. Their obsolete
  diagnostics are never suppressed.
- `aspire run --watch` does not watch `AddDotnetProject` resources yet, so hot reload uses
  `dotnet watch` until it does.

The organization's record also asks for health checks per service, deployment through Aspire,
generated infrastructure, and managed identities. Finance deploys no service, so those parts do
not apply. Its options are still validated at start, inside the MAUI application.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| No orchestration, with `launchSettings.json` only | It starts the application but not the dashboard or a test harness, and it gives no telemetry view during development. |
| Aspire in production as well | Finance hosts nothing, so there is nothing to orchestrate on the user's PC. Shipping Aspire would only add weight. |
| An AppHost on `Aspire.AppHost.Sdk` with `AddProject<Projects.*>` | Obsolete in Aspire 17; with warnings as errors the AppHost would not build. |
| A strongly typed resource extensions project for the AppHost | It pays off when infrastructure resources are shared across many projects. Finance's AppHost wires the application and a few stand-ins directly. |
| A `ProjectReference` from the AppHost to the MAUI project | The Aspire integration adds the project by path. A reference would pull the Windows target into the AppHost. |

## Consequences

```meta
```

- `Aspire.Hosting.Maui` is a preview package, so an Aspire upgrade can break the AppHost. Nothing
  the user runs depends on it.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-23 | Proposed: the application joins through `Aspire.Hosting.Maui`, and stand-ins for the online sources run beside it. | Aspire has its own way to start a MAUI application, and Finance now calls online sources. |
| 2026-11-24 | Proposed: Aspire 17, with the AppHost on `Microsoft.NET.Sdk` adding projects through `AddDotnetProject`. | Aspire 17 made the AppHost SDK and `AddProject` obsolete, and the organization's [ADR 0003](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0003-aspire-configuration-and-infrastructure.md) adopted it. |
| 2026-10-08 | Proposed: Aspire in development only, with `Finance.AppHost` and `Finance.ServiceDefaults` and no hard-coded ports. | Adopted from the organization's former ADR 0003 (Aspire for ASP.NET services), as Backlog applies it. |
