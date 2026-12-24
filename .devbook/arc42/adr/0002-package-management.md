# Package Management

```meta
date: 2026-12-24
related: [.devbook/arc42/adr/0001-platform-and-build.md, .devbook/arc42/building-blocks/ci-cd-pipeline.md, .devbook/arc42/02-constraints.md#technical-constraints]
```

NuGet Central Package Management: every package version is pinned once at the repository root and
locked per project. A version is chosen only after it has been public for 72 hours, the
organization's own `JSdotNet.*` packages excepted.

## Compared with the Default

```meta
```

Taken over from the organization's [0002: Package Management](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0002-package-management.md) as written, with one difference:

- The publish-age exception lists `JSdotNet.*` only, because Finance publishes no packages.

## Why

```meta
```

- Versions that drift between projects, and indirect packages nobody pinned, make every upgrade
  harder.
- A hijacked or broken release is usually found within days, so a version that has aged is a safer
  choice.
- Projects inherit versions and build policy from the root, so a new project is right without
  copying anything.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| A version per project file | The same package ends up at several versions. |
| Floating versions such as `1.2.*` | Two restores of one commit can differ. |
| No minimum age, only vulnerability scans | A scan finds a bad release after it has been restored. |
| Pinning without lock files | Pinning would change the resolved packages with no diff that shows it. |

## Consequences

```meta
```

- The wait holds back an urgent security fix too. Pinning the fixed version by hand gets past it.
- The publish age protects the choice of a version, not every restore.
- A Dependabot update for NuGet must regenerate every lock file, which needs a workflow and a
  `LOCKFILE_TOKEN` secret.
- A nested `Directory.Build.props` without the import drops the build policy without a warning.

## How to Apply

```meta
```

### Central Versions

Every version lives in the root `Directory.Packages.props`, with
`CentralPackageTransitivePinningEnabled` on. `RestorePackagesWithLockFile` commits a
`packages.lock.json` per project. Versions are exact, and a project file never holds one.

### Publish Age

The root `nuget.config` sets the minimum age on its one source:

```xml
<packageSources>
  <clear />
  <add key="nuget.org" value="https://api.nuget.org/v3/index.json" minPublishAgeHours="72" />
</packageSources>
<minPublishAgeExceptions>
  <package pattern="JSdotNet.*" />
</minPublishAgeExceptions>
```

`dotnet package add` and `dotnet package update` then never pick a younger version. A restore does
not check the age of an exact version, so the reviewed change to the pin guards the rest.

### Build File Inheritance

MSBuild reads only the nearest `Directory.Build.props`, so a nested one imports the root:

```xml
<!-- tests/Directory.Build.props -->
<Project>
  <Import Project="$([MSBuild]::GetPathOfFileAbove('Directory.Build.props', '$(MSBuildThisFileDirectory)../'))" />
  <PropertyGroup>
    <IsPackable>false</IsPackable>
  </PropertyGroup>
</Project>
```

- The import is the first line of a nested file. What follows only adds, and never switches off a
  warning or an analyzer.
- `Directory.Packages.props` is never nested.
- `scripts/Directory.Build.props` imports the root and turns lock files off, per
  [Scripts](0015-scripts.md).

### Lock Files

- CI restores with `--locked-mode`, so a lock file that does not match fails the build.
- [The pipeline](../building-blocks/ci-cd-pipeline.md#lock-files-on-nuget-updates) regenerates the
  lock files of a Dependabot pull request before its checks run.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Takes the number and structure of the organization's record 0002. Was 0007. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: a minimum publish age of 72 hours, with `JSdotNet.*` excepted, and nested props files that import the root. | The organization's [ADR 0002](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0002-package-management.md) now holds package management on its own. |
| 2026-11-25 | Proposed: transitive pinning on, with a committed `packages.lock.json` per project restored in locked mode. | The organization's [ADR 0001](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0001-platform-and-build.md) turns pinning on and adds lock files; Finance has no code to migrate. |
| 2026-10-08 | Proposed: Central Package Management with versions only in `Directory.Packages.props` and transitive pinning off. | Adopted from the organization's former ADR 0002 (central package management), as Backlog applies it. |
