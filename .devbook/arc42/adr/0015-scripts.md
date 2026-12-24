# Scripts

```meta
date: 2026-12-24
related: [.devbook/arc42/adr/0001-platform-and-build.md, .devbook/arc42/adr/0002-package-management.md]
```

Repository automation is a script in `scripts/`: PowerShell 7 when it only runs commands, a C#
file-based app when it holds logic.

## Why

```meta
```

- Most automation is a few calls to `git`, `gh`, `dotnet`, or `aspire`. PowerShell says that in fewer
  lines than C#.
- Logic needs types, packages, and a debugger. A C# file-based app has them, with the package
  versions of the application.
- PowerShell 7 runs the same on a PC and in CI.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| C# for every script | A three-command script becomes a program around `Process.Start`. |
| PowerShell for every script | A larger script loses type checking and packages. |
| Bash | It needs a separate shell on Windows. |
| Python | A second runtime to install and keep current. |
| A console project per script | A project file and a solution entry for one file. |

## Consequences

```meta
```

- There are two script languages to read, so the table below decides and not taste.
- A PowerShell script that grows logic has to be rewritten in C#.
- The PC and the CI runner need PowerShell 7 beside the .NET SDK.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| A script that deploys | None | Finance has no environment to deploy to. |

## How to Apply

```meta
```

| The script | Written in | Run with |
| --- | --- | --- |
| Runs commands in order and passes their output on | PowerShell 7 | `pwsh scripts/<verb-noun>.ps1` |
| Parses data, calls an API, needs a package, or branches | C# file-based app | `dotnet run scripts/<verb-noun>.cs` |

### Every Script

- One file per task, named verb first, flat in `scripts/`. A task never has a version in each language.
- A script takes parameters, never edits to its source, and returns a non-zero exit code on failure.
- It runs the same on a PC and in CI. A workflow step longer than a few lines calls a script.
- It holds no secret and never references an application project.
- A routine action on a running application, such as resetting the test data folder, is an
  [AppHost command](0003-aspire-configuration-and-infrastructure.md#apphost) and not a script.

### PowerShell

A script targets PowerShell 7, never Windows PowerShell 5.1. It stops at the first error, also one from a
native command:

```powershell
#Requires -Version 7.4
param([string] $Configuration = 'Release')

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

dotnet restore --locked-mode
dotnet build --no-restore --configuration $Configuration
```

### C# File-Based Apps

- A script names its packages with `#:package` and no version, so the version comes from
  [`Directory.Packages.props`](0002-package-management.md#central-versions).
- It is never added to the solution.
- `scripts/Directory.Build.props` imports the root file and turns lock files off.

### Further Reading

- [File-based apps](https://learn.microsoft.com/dotnet/core/sdk/file-based-apps)
- [PowerShell preference variables](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_preference_variables)

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0015. Was 0009, Scripting. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: PowerShell 7 for scripts that only run commands, and C# for scripts with logic. | A script of three commands is shorter in PowerShell, and logic needs types, packages, and a debugger. |
| 2026-11-24 | Proposed: the scripts run on the .NET 11 SDK. | The runtime moved to .NET 11. |
| 2026-10-08 | Proposed: .NET 10 file-based apps under `scripts/`, run with `dotnet run`. | Adopted from the organization's former ADR 0019 (C# standalone script files). |
