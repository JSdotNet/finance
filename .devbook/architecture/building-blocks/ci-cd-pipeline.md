# CI/CD Pipeline

```meta
c4: [harness.pipeline]
related: [.devbook/architecture/07-deployment-view.md#build-and-release, .devbook/architecture/adr/0002-package-management.md, .devbook/architecture/adr/0014-testing.md, .devbook/architecture/adr/0021-packaging-and-release.md, .devbook/tech/tooling.md#github-actions]
```

The GitHub Actions workflows that take a change from a pull request to a signed release. Three exist.
The rest come with the first projects.

```text
.github/
├── dependabot.yml                exists
└── workflows/
    ├── auto-merge.yml            exists
    ├── devbook-meta.yml          exists: the devbook check
    ├── demo-check.yml            exists: the tables of the click demo
    ├── pull-request.yml          the required checks
    ├── nightly.yml               timings, evidence, and slow checks
    ├── release.yml               the signed package
    └── dependabot-lockfiles.yml  repairs the lock files of a Dependabot update
```

## Interfaces

```meta
```

| Workflow | Runs on | Does |
| --- | --- | --- |
| `pull-request.yml` | Every pull request | Locked restore, build, every test level, the C4 `--check`, CodeQL, and dependency review |
| `nightly.yml` | Once a night on `main` | Journeys with evidence, and timings against a baseline |
| `release.yml` | A release | Builds and signs the MSIX, writes the App Installer file, and publishes both |
| `dependabot-lockfiles.yml` | A Dependabot NuGet pull request | Regenerates every lock file |

- **Pull request.** The cheapest tests run first, and every level blocks a merge. A failed run keeps its
  results, screenshots, and logs. The C4 container level starts the AppHost, so it stays out of CI.
- **Nightly.** A slower run opens an issue and never fails a merge. The evidence goes to `evidence/main`,
  so the workflow needs the right to push there. At [testing level](../adr/0014-testing.md#testing-level)
  4 it also proves that every proof fails without its claim.
- **A failing run on `main`** opens one issue with a fixed title, and none when one is still open.
- **Actions.** Official actions are pinned to their major version, and Dependabot keeps them current.

## Integration

```meta
```

### Dependency Updates

- Dependabot runs weekly, today for GitHub Actions and npm. A NuGet entry joins with the first projects.
- Minor and patch updates are grouped into one pull request per ecosystem.
- One group moves every `Aspire.*` package together, majors included, so the AppHost and its integrations
  never drift apart.
- Other majors stay with the package-update schedule, where a person reviews the move.

The groups of the NuGet entry:

```yaml
groups:
  aspire:
    patterns: ["Aspire.*"]
  minor-and-patch:
    update-types: [minor, patch]
```

The entries of today ignore every major version with `dependency-name: "*"`. The NuGet entry cannot copy
that, because it would block the `Aspire.*` majors too. It lists the other packages by name instead.

### Lock Files on NuGet Updates

Dependabot rewrites only the lock files of projects that reference the package directly. Central versions
also pin a package in the lock file of every other project, per
[Package Management](../adr/0002-package-management.md). The locked restore then fails with NU1004.

`dependabot-lockfiles.yml` repairs each such pull request:

- It runs `dotnet restore --force-evaluate` on the same operating system as the pull request checks, and
  pushes the files that changed.
- It pushes with `LOCKFILE_TOKEN`, a Dependabot secret that may write to this repository's contents. A
  push with `GITHUB_TOKEN` starts no checks.
- It fails when the secret is missing. It skips the run that its own push starts.
- Dependabot no longer rebases a branch someone else pushed to. The comment `@dependabot recreate` gives a
  fresh one.

```yaml
name: Dependabot lock files
on:
  pull_request:
    types: [opened, synchronize, reopened]
    branches: [main]
permissions:
  contents: read
concurrency:
  group: dependabot-lockfiles-${{ github.event.pull_request.number }}
  cancel-in-progress: true
jobs:
  lockfiles:
    if: ${{ github.actor == 'dependabot[bot]' && startsWith(github.head_ref, 'dependabot/nuget/') }}
    runs-on: windows-latest # the system the pull request restore runs on
    defaults:
      run:
        shell: bash
    steps:
      - name: Require the push token
        env: { LOCKFILE_TOKEN: "${{ secrets.LOCKFILE_TOKEN }}" }
        run: |
          [ -n "$LOCKFILE_TOKEN" ] || { echo "::error::LOCKFILE_TOKEN Dependabot secret is not set"; exit 1; }
      - uses: actions/checkout@v7
        with:
          ref: ${{ github.head_ref }}
          token: ${{ secrets.LOCKFILE_TOKEN }}
      - uses: actions/setup-dotnet@v6
        with: { global-json-file: global.json }
      - run: dotnet restore --force-evaluate
      - name: Push the lock files
        env: { BRANCH: "${{ github.head_ref }}" }
        run: |
          git add -- '*packages.lock.json'
          git diff --cached --quiet && exit 0
          git config user.name 'github-actions[bot]'
          git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
          git commit -m 'build(deps): regenerate the lock files for the bump'
          git push origin "HEAD:$BRANCH"
```

### Auto-merge

- Once the pull request checks run, `main` accepts only a pull request that passed them.
- A pull request marked ready merges when every required check is green. A draft never merges, and
  turning a pull request back into a draft stops a waiting merge.
- Dependabot's grouped updates take the same path. A red check leaves them for a person.

### Rollback

- A bad release is followed by a new one, because App Installer moves forward.
- Once a release has written a new file format, a mistake is fixed forward.
- An older build refuses newer data, so going back is safe only while the file format is unchanged.

## Dependencies

```meta
```

| Direction | What | Through |
| --- | --- | --- |
| Uses it | Every change to Finance | Required checks |
| Uses it | [Packaging and Release](../adr/0021-packaging-and-release.md) | `release.yml` |
| It needs | [C4 Generator](c4-generator.md) | `--check` |
| It needs | The signing certificate, and `LOCKFILE_TOKEN` | A repository secret, and a Dependabot secret |

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| Each change on `main` is deployed to every environment | `release.yml` publishes a signed package | Finance has no server. |
| Smoke checks after a deployment, and an automatic rollback | None | A user installs the release. |
| Sign-in to Azure, without a stored credential | None | Finance deploys nothing to Azure. |
| Linux runners | Windows runners | The application targets Windows. |
| Integration tests in containers | On a temporary folder | Files are the only store. |
| Each other major gets a pull request of its own | It stays with the package-update schedule | A person reviews the move there. |
| A feature flag turns a risky feature off | None | One user can wait for the next release. |
