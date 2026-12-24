# Platform and Build

```meta
date: 2026-12-24
related: [.devbook/arc42/02-constraints.md#technical-constraints, .devbook/arc42/adr/0002-package-management.md, .devbook/arc42/adr/0007-application-layer.md]
```

Finance runs on the newest generally available .NET release and its C# version, standard-term
releases included. It builds with one policy in which every warning is an error.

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
| A nested `.editorconfig` per folder | A folder could then switch off a rule without anyone noticing. |
| A target framework per project file | The baseline would drift project by project. |

## Consequences

```meta
```

- One major upgrade per year instead of one per two years.
- An analyzer or SDK update can break the build, so it lands in its own `chore:` pull request.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| One target framework for every project | The Windows application targets `net11.0-windows` | It is the same release for the one platform Finance runs on. |

## How to Apply

```meta
```

**Runtime.** The repository moves to a new release within three months of its general availability.
`global.json` pins the SDK with `"rollForward": "latestFeature"`. The C# version is the SDK default.
The versions in use are in [the technology chapters](../../tech/shared.md#net). The solution file is
`Finance.slnx`.

**Build policy**, set once in the root `Directory.Build.props`, which every folder inherits, per
[Package Management](0002-package-management.md#build-file-inheritance):

```xml
<AnalysisLevel>latest</AnalysisLevel>
<EnforceCodeStyleInBuild>true</EnforceCodeStyleInBuild>
<TreatWarningsAsErrors>true</TreatWarningsAsErrors>
<WarningsAsErrors>$(WarningsAsErrors);CS8509</WarningsAsErrors>
```

- One root `.editorconfig` holds every style and analyzer severity. There are no nested ones.
- `TreatWarningsAsErrors` is on in every configuration, debug builds included.
- CS8509 warns about a `switch` that misses a case. It is named because the exhaustive match on
  [`Result<T>`](../building-blocks/results.md) depends on it.
- The [pull request pipeline](../building-blocks/ci-cd-pipeline.md) builds with this same policy.
- Aspire's analyzers belong to the build like any other, so an obsolete Aspire API fails it, per
  [Aspire](0003-aspire-configuration-and-infrastructure.md#apphost).

### Further Reading

- [.NET support policy](https://dotnet.microsoft.com/platform/support/policy/dotnet-core)

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0001. Was 0008, Runtime. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: one build policy, with every warning an error and CS8509 named. | A new warning should stop while the code is written, and the `Result<T>` union depends on CS8509. |
| 2026-11-24 | Proposed: .NET 11 with C# 15, SDK pinned in `global.json`, following the newest GA release. | Support for a standard-term release now lasts as long as for a long-term one. |
| 2026-10-08 | Proposed: .NET 10 with C# 14, set once in `Directory.Build.props`, in a `.slnx` solution. | Adopted from the organization's former ADR 0001 (Adopt .NET 10), as Backlog applies it. |
