# Packaging and Release

```meta
date: 2026-12-24
related: [.devbook/arc42/07-deployment-view.md#production, .devbook/arc42/02-constraints.md#technical-constraints, .devbook/arc42/adr/0010-frontend.md]
c4-touches: [finance.app]
```

Finance ships as one signed MSIX package from GitHub Releases and updates itself through an App
Installer file, the same way Backlog does. A debug build stays unpackaged.

| Part | Choice |
| --- | --- |
| Package | A single MSIX for sideloading, with its own package name |
| Source | GitHub Releases of this repository, with the certificate beside the package |
| Updates | The App Installer file checks at launch, every 8 hours at most, and in the background |
| Signing | A self-signed certificate, which the user trusts once per PC |
| Local application data | Not redirected: the package opts out of Windows' file virtualization |

## Why

```meta
```

- Backlog's [deployment view](https://github.com/JSdotNet/Backlog/blob/main/.devbook/arc42/07-deployment-view.md)
  describes this setup in use. Its scripts and release workflow are the starting point here.
- MSIX installs and removes the application cleanly, and App Installer updates it with no update
  code in Finance.
- GitHub Releases costs nothing and needs no server.
- Finance has one user, so trusting a certificate by hand once per PC is acceptable.
- Settings and logs sit in local application data. Without the opt-out, Windows would move them
  to a private folder of the package that the user cannot easily find.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Microsoft Store | A listing and a review for an application with one user. |
| An unpackaged folder | No update path, and the user would copy files by hand. |
| A paid signing certificate | A yearly cost for one user, who can trust a self-signed one. |
| Backlog's certificate and package name | One leaked secret would then sign both applications, and Windows would treat them as one. |

## Consequences

```meta
```

- The repository is public, so its releases are too. A package holds no data and no secret.
- An update can bring a new file format. An older build then refuses newer data, as scenario Q3
  in [Quality Requirements](../10-quality-requirements.md#quality-scenarios) asks.
- The signing certificate and its password are secrets of this repository's release workflow. A
  lost certificate means trusting a new one on each PC.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Drops the section that compared this record with a default. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Renumbered from 0016. | The numbers up to 0019 follow the organization's records. |
| 2026-12-23 | Proposed: a signed MSIX from GitHub Releases, updated through App Installer. | The owner chose the same setup as Backlog. |
