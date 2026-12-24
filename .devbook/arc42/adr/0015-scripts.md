# Scripts

```meta
date: 2026-12-24
related: [.devbook/arc42/adr/0001-platform-and-build.md, .devbook/arc42/adr/0002-package-management.md]
```

Repository automation is a script in `scripts/`: PowerShell 7 when it only runs commands, a C#
file-based app when it holds logic.

## Compared with the Default

```meta
```

Taken over from the organization's [0015: Scripts](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0015-scripts.md) as written. Only its deployment example is left out, because Finance deploys
nothing.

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

## How to Apply

```meta
```

| The script | Written in | Run with |
| --- | --- | --- |
| Runs commands in order and passes their output on | PowerShell 7 | `pwsh scripts/<verb-noun>.ps1` |
| Parses data, calls an API, needs a package, or branches | C# file-based app | `dotnet run scripts/<verb-noun>.cs` |

- One file per task, named verb first, flat in `scripts/`.
- A script takes parameters and returns a non-zero exit code on failure.
- A workflow step longer than a few lines calls a script.
- A script holds no secret and never references an application project.
- A PowerShell script sets `$ErrorActionPreference = 'Stop'` and
  `$PSNativeCommandUseErrorActionPreference = $true`, so it stops at the first error.
- A C# script names its packages with `#:package` and no version, so the version comes from
  `Directory.Packages.props`.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Takes the number and structure of the organization's record 0015. Was 0009, Scripting. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: PowerShell 7 for scripts that only run commands, and C# for scripts with logic. | The organization's [ADR 0015](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0015-scripts.md) allows both and says which to use when. |
| 2026-11-24 | Proposed: the scripts run on the .NET 11 SDK. | The runtime moved to .NET 11. |
| 2026-10-08 | Proposed: .NET 10 file-based apps under `scripts/`, run with `dotnet run`. | Adopted from the organization's former ADR 0019 (C# standalone script files). |
