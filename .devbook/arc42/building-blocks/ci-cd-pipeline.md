# CI/CD Pipeline

```meta
c4: [harness.pipeline]
related: [.devbook/arc42/07-deployment-view.md#build-and-release, .devbook/arc42/adr/0002-package-management.md, .devbook/arc42/adr/0014-testing.md, .devbook/arc42/adr/0021-packaging-and-release.md, .devbook/tech/tooling.md#github-actions]
```

The GitHub Actions workflows that take a change from a pull request to a signed release. None exists
yet. They come with the first projects.

## Compared with the Default

```meta
```

Adapted from the organization's [building block](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/building-blocks/ci-cd-pipeline.md):

| Default | Finance |
| --- | --- |
| `deploy.yml` runs `aspire deploy` per environment | `release.yml` publishes a signed package to GitHub Releases |
| Smoke checks after a deployment, and an automatic rollback | Left out: a user installs the release |
| Linux runners | Windows runners, because the application targets Windows |
| Integration tests in containers | A temporary folder |
| Majors outside Aspire get their own pull request | They stay with the package-update schedule, as today |
| Sign-in to Azure | Left out |

Pull request checks, the nightly run, lock file repair, and auto-merge are as written.

## Interfaces

```meta
```

| Workflow | Runs on | Does |
| --- | --- | --- |
| `pull-request.yml` | Every pull request | Locked restore, build, every test level, the C4 `--check`, CodeQL, and dependency review |
| `nightly.yml` | Once a night on `main` | Journeys with evidence, and timings against a baseline |
| `release.yml` | A release | Builds and signs the MSIX, writes the App Installer file, and publishes both |
| `dependabot-lockfiles.yml` | A Dependabot NuGet pull request | Regenerates every lock file |

The devbook check in `devbook-meta.yml` and `auto-merge.yml` exist already and stay.

## Integration

```meta
```

### Dependency Updates

- Dependabot runs weekly for NuGet and GitHub Actions. Minor and patch updates are grouped into one
  pull request per ecosystem.
- One group moves every `Aspire.*` package together, majors included.

### Lock Files on NuGet Updates

Dependabot rewrites only the lock files of projects that reference the package directly. The locked
restore then fails. `dependabot-lockfiles.yml` runs `dotnet restore --force-evaluate` and pushes the
files that changed. It pushes with `LOCKFILE_TOKEN`, a Dependabot secret, because a push with
`GITHUB_TOKEN` starts no checks.

### Auto-merge

- Once the pull request checks run, `main` accepts only a pull request that passed them.
- A pull request marked ready merges when every required check is green. A draft never merges.

### Rollback

- A bad release is followed by a new one, because App Installer moves forward.
- An older build refuses newer data, so going back is safe only while the file format is unchanged.

## Dependencies

```meta
```

| Direction | What | Through |
| --- | --- | --- |
| Uses it | Every change to Finance | Required checks |
| Uses it | [Packaging and Release](../adr/0021-packaging-and-release.md) | `release.yml` |
| It needs | [C4 Generator](c4-generator.md) | `--check` |
| It needs | The signing certificate and `LOCKFILE_TOKEN` | Repository secrets |
