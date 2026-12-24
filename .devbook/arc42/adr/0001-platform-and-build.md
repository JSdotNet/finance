# Platform and Build

```meta
date: 2026-12-24
related: [.devbook/arc42/02-constraints.md#technical-constraints, .devbook/arc42/adr/0002-package-management.md, .devbook/arc42/adr/0007-application-layer.md]
```

Finance runs on the newest generally available .NET release and its C# version, standard-term
releases included. It builds with one policy in which every warning is an error.

## Compared with the Default

```meta
```

Taken over from the organization's [0001: Platform and Build](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0001-platform-and-build.md) as written, with these additions:

- The Windows application targets `net11.0-windows`, the same release for one platform.
- `Finance.slnx` is the solution file.

## Why

```meta
```

- A standard-term release gets the same 24 months of support as a long-term one, counted from the
  next release. Staying on the long-term release buys no support time and delays language features
  by a year.
- One build policy stops a new warning while the code is written, instead of on `main`.
- Finance has no code yet, so it starts on this release and migrates nothing.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Stay on the newest long-term release | Both reach end of support together, and features arrive a year later. |
| Preview language or runtime features | They change between releases and can disappear. |
| Warnings as errors only in CI | A warning is then found after the push. |
| A target framework per project file | The baseline would drift project by project. |

## Consequences

```meta
```

- One major upgrade per year instead of one per two years.
- An analyzer or SDK update can break the build, so it lands in its own `chore:` pull request.

## How to Apply

```meta
```

**Runtime.** The repository moves to a new release within three months. `global.json` pins the SDK
with `"rollForward": "latestFeature"`. The C# version is the SDK default. The versions in use are in
[the technology chapters](../../tech/shared.md#net).

**Build policy**, set once in the root `Directory.Build.props`, which every folder inherits, per
[Package Management](0002-package-management.md#build-file-inheritance):

```xml
<AnalysisLevel>latest</AnalysisLevel>
<EnforceCodeStyleInBuild>true</EnforceCodeStyleInBuild>
<TreatWarningsAsErrors>true</TreatWarningsAsErrors>
<WarningsAsErrors>$(WarningsAsErrors);CS8509</WarningsAsErrors>
```

- One root `.editorconfig` holds every style and analyzer severity. There are no nested ones.
- CS8509 warns about a `switch` that misses a case. It is named because the exhaustive match on
  [`Result<T>`](../building-blocks/results.md) depends on it.
- The [pull request pipeline](../building-blocks/ci-cd-pipeline.md) builds with this same policy.
- An obsolete Aspire API fails the build like any other warning.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Takes the number and structure of the organization's record 0001. Was 0008, Runtime. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: one build policy, with every warning an error and CS8509 named. | The organization's [ADR 0001](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0001-platform-and-build.md) asks for it, and the `Result<T>` union depends on it. |
| 2026-11-24 | Proposed: .NET 11 with C# 15, SDK pinned in `global.json`, following the newest GA release. | The organization's [ADR 0001](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0001-platform-and-build.md) moved to the newest GA release once STS support matched LTS. |
| 2026-10-08 | Proposed: .NET 10 with C# 14, set once in `Directory.Build.props`, in a `.slnx` solution. | Adopted from the organization's former ADR 0001 (Adopt .NET 10), as Backlog applies it. |
