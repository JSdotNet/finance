# Package Management

```meta
date: 2026-12-24
related: [.devbook/architecture/adr/0001-platform-and-build.md, .devbook/architecture/building-blocks/ci-cd-pipeline.md, .devbook/architecture/02-constraints.md#technical-constraints]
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
- A pin that lifts an indirect package past an advisory outlives its reason unless somebody removes it.
  Each one therefore says when it goes.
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

### Advisory Pins

With transitive pinning on, a `PackageVersion` that no project references still lifts an indirect package
to the version it names. Finance uses that for one reason only: to move a vulnerable indirect package past
its advisory before the package that brings it does.

```xml
<!-- GHSA-xxxx-xxxx-xxxx: Some.Parent 4.2.0 still asks for the vulnerable 1.3.0.
     Drop this pin once Some.Parent asks for 1.3.1 or later itself. -->
<PackageVersion Include="Some.Transitive" Version="1.3.1" />
```

- The comment above the pin names the advisory, the package that brings the vulnerable version, and the
  condition for dropping the pin.
- The pull request shows the lift in the committed lock files.
- A pin below what a dependency asks for fails the restore with NU1109. Raise the pin; transitive pinning
  stays on.
- An update of the package that brings it checks whether the pin can go.

### Build File Inheritance

Versions and build policy live in two files at the root, and every project inherits both. MSBuild
reads only the nearest file of each name above a project, so a nested one replaces the root unless it
imports it:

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

- The import is the first line of a nested file, so what follows it overrides the root on purpose.
- A nested file only adds. It never switches off a warning or an analyzer of the root.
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
