# Package Management

```meta
date: 2026-12-24
related: [.devbook/arc42/adr/0001-platform-and-build.md, .devbook/arc42/building-blocks/ci-cd-pipeline.md, .devbook/arc42/02-constraints.md#technical-constraints]
```

NuGet Central Package Management: every package version is pinned once at the repository root and
locked per project. A version is chosen only after it has been public for 72 hours, the
organization's own `JSdotNet.*` packages excepted.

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

- The wait holds back an urgent security fix too, even from `dotnet package update --vulnerable`. Pinning the fixed version by hand gets past it.
- The publish age protects the choice of a version, not every restore. It does not replace the review
  of a changed pin.
- `JSdotNet.*` packages have no wait. The pipeline that publishes them is their protection.
- Transitive pinning puts every package's pin in every lock file. A Dependabot update for NuGet must
  therefore regenerate them all, which needs a workflow and a
  `LOCKFILE_TOKEN` secret.
- A nested `Directory.Build.props` without the import drops the build policy without a warning.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| An exception to the publish age for the application's own packages | Only `JSdotNet.*` is listed | Finance publishes no packages. |

## How to Apply

```meta
```

### Central Versions

Every version lives in the root `Directory.Packages.props`, with
`CentralPackageTransitivePinningEnabled` on. `RestorePackagesWithLockFile` commits a
`packages.lock.json` per project. Versions are exact, and a project file never holds one.

### Publish Age

The root `nuget.config` sets the minimum age on its one source. This needs NuGet 8.0, which comes with
.NET SDK 11.0.100:

```xml
<packageSources>
  <clear />
  <add key="nuget.org" value="https://api.nuget.org/v3/index.json" minPublishAgeHours="72" />
</packageSources>
<minPublishAgeExceptions>
  <package pattern="JSdotNet.*" />
</minPublishAgeExceptions>
```

- `dotnet package add` and `dotnet package update` then never pick a younger version.
- A restore of a floating version fails with NU1020.
- A restore does not check the age of an exact version, indirect ones included. The reviewed `chore:`
  pull request that changes the pin guards the rest.
- A second `nuget.config` that defines the source again without the attribute sets the age back to 0.

**Why `JSdotNet.*` is excepted.** The wait guards against a hijacked or broken release by someone
else. The owner's packages have passed the owner's own pipeline, so waiting adds nothing. Only a prefix
that is reserved on nuget.org may be listed, because a stranger can publish under any other.

### Build File Inheritance

Versions and build policy live in two files at the root, and every project inherits both. MSBuild
reads only the nearest `Directory.Build.props` above a project, so a nested one replaces the root
unless it imports it:

```text
Directory.Packages.props       every version, the only one in the repository
Directory.Build.props          the build policy for every project
src/                           no nested file: inherits the root
tests/Directory.Build.props    imports the root, adds what only tests need
scripts/Directory.Build.props  imports the root, turns lock files off
```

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
- `Directory.Packages.props` is never nested, because two would mean two versions of one package.
- A project file holds only what is its own.
- `scripts/Directory.Build.props` imports the root and turns lock files off, per
  [Scripts](0015-scripts.md).

### Lock Files

- CI restores with `--locked-mode`, so a lock file that does not match fails the build.
- [The pipeline](../building-blocks/ci-cd-pipeline.md#lock-files-on-nuget-updates) regenerates the
  lock files of a Dependabot pull request before its checks run. Dependabot rewrites only the lock
  files of direct consumers, and the stale rest fails with NU1004.

### Further Reading

- [Central Package Management](https://learn.microsoft.com/nuget/consume-packages/central-package-management)
- [Minimum package publish age](https://learn.microsoft.com/nuget/consume-packages/minimum-package-publish-age)
- [Customize the build by folder](https://learn.microsoft.com/visualstudio/msbuild/customize-by-directory)

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0002. Was 0007. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: a minimum publish age of 72 hours, with `JSdotNet.*` excepted, and nested props files that import the root. | A version that has been public for days is a safer choice, and a new project should be right without copying anything. |
| 2026-11-25 | Proposed: transitive pinning on, with a committed `packages.lock.json` per project restored in locked mode. | Two restores of one commit then give the same packages, and Finance has no code to migrate. |
| 2026-10-08 | Proposed: Central Package Management with versions only in `Directory.Packages.props` and transitive pinning off. | Adopted from the organization's former ADR 0002 (central package management), as Backlog applies it. |
