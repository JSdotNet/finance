# 07. Deployment View

```meta
related: [.devbook/architecture/05-building-block-view.md]
```

Finance has two environments: the user's own Windows PC, and the developer's machine. No
part of Finance is deployed to a server or a cloud subscription.

## Production

```meta
related: [.devbook/architecture/adr/0005-persistence.md, .devbook/architecture/adr/0021-packaging-and-release.md, .devbook/architecture/adr/0012-observability.md]
```

![Production](c4:production)

| Node | Runs | Notes |
| --- | --- | --- |
| Windows PC | Finance and its libraries, `Finance.ServiceDefaults` included | One installation, as a signed MSIX package per [Packaging and Release](adr/0021-packaging-and-release.md). |
| Data folder | The JSON files | A folder the user picks under their OneDrive and sets to stay available offline. Its layout is in [08](08-crosscutting-concepts.md#persistence). |
| Local application data | Settings, bunq secrets, the call log, and the diagnostic log | Never in the data folder, so OneDrive never gets them. |
| OneDrive client | Microsoft's sync client | Backs up the data folder. Finance neither starts nor controls it. |
| OneDrive | Microsoft's cloud storage | Holds the backup and its version history. It is the user's own account, not a Finance resource. |
| App Installer | Windows' own installer | Checks GitHub Releases for a new version and installs it. |

The AppHost and the Aspire dashboard are absent in production. Diagnostics go to the local log,
and to Application Insights only when the user has switched it on.

## Development

```meta
related: [.devbook/architecture/05-building-block-view.md#development-harness, .devbook/architecture/06-runtime-view.md#development-run-with-playwright]
```

![Development](c4:development)

Everything runs on the developer's PC. The AppHost starts the application against a test data
folder outside OneDrive, so development and test runs never touch the real records.

## Build and Release

```meta
related: [.devbook/architecture/building-blocks/ci-cd-pipeline.md, .devbook/architecture/adr/0021-packaging-and-release.md]
```

GitHub Actions checks each pull request on a Windows runner and publishes a signed package to GitHub
Releases. [CI/CD Pipeline](building-blocks/ci-cd-pipeline.md) describes the workflows. None of the new
ones exists yet; they arrive with the first projects.
