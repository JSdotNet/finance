# Scripting

```meta
date: 2026-12-23
related: [.devbook/arc42/adr/0008-runtime.md, .devbook/arc42/adr/0007-package-management.md]
```

Finance keeps its repository automation in `scripts/`, one file per task, as the organization's
[ADR 0015: Scripts](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0015-scripts.md) prescribes. The work decides the
language:

| The script | Written in | Run with |
| --- | --- | --- |
| Only runs commands in order | PowerShell 7 | `pwsh scripts/<verb-noun>.ps1` |
| Parses data, calls an API, needs a package, or branches | A .NET 11 file-based app in C# | `dotnet run scripts/<verb-noun>.cs` |

## Why

```meta
```

- Most automation is a few calls to `git`, `gh`, `dotnet`, or `aspire`. PowerShell says that in
  fewer lines than C#, and runs the same on a PC and in CI.
- Logic needs types, packages, and a debugger. A C# file-based app has them, on the SDK that
  [the runtime record](0008-runtime.md) already requires.
- A `#:package` directive without a version takes the version from `Directory.Packages.props`,
  so scripts stay in step with [the package catalog](0007-package-management.md).
- A single C# file needs no project, no solution entry, and no restore lock file.
- Scripts are tooling only. They never reference an application project.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| C# for every script | A three-command script becomes a program around `Process.Start`. |
| PowerShell for every script | A larger script loses type checking and packages. |
| Bash | It needs a separate shell on Windows. |
| Python | It adds a second runtime to install and keep current, outside the .NET toolchain. |
| A console project per tool | It needs a `.csproj` and a solution entry for what is usually one short, single-purpose file. |

## Consequences

```meta
```

- A PowerShell script that grows logic has to be rewritten in C#.
- The PC and the CI runner need PowerShell 7 beside the .NET SDK.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-23 | Proposed: PowerShell 7 for scripts that only run commands, and C# for scripts with logic. | The organization's [ADR 0015](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0015-scripts.md) allows both and says which to use when. |
| 2026-11-24 | Proposed: the scripts run on the .NET 11 SDK. | The runtime moved to .NET 11. |
| 2026-10-08 | Proposed: .NET 10 file-based apps under `scripts/`, run with `dotnet run`. | Adopted from the organization's former ADR 0019 (C# standalone script files). |
