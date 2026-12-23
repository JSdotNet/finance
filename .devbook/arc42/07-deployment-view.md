# 07. Deployment View

```meta
related: [.devbook/arc42/05-building-block-view.md]
```

Finance has two environments: the user's own Windows PC, and the developer's machine. No
part of Finance is deployed to a server or a cloud subscription.

## Production

```meta
related: [.devbook/arc42/adr/0002-storage.md, .devbook/arc42/adr/0016-packaging-and-release.md, .devbook/arc42/adr/0005-observability.md]
```

![Production](c4:production)

| Node | Runs | Notes |
| --- | --- | --- |
| Windows PC | Finance and its libraries | One installation, as a signed MSIX package per [Packaging and Release](adr/0016-packaging-and-release.md). |
| Data folder | The JSON files | A folder the user picks under their OneDrive. Its layout is in [08](08-crosscutting-concepts.md#persistence). |
| Local application data | Settings, bunq secrets, the call log, and the diagnostic log | Never in the data folder, so OneDrive never gets them. |
| OneDrive client | Microsoft's sync client | Backs up the data folder. Finance neither starts nor controls it. |
| OneDrive | Microsoft's cloud storage | Holds the backup and its version history. It is the user's own account, not a Finance resource. |
| App Installer | Windows' own installer | Checks GitHub Releases for a new version and installs it. |

The AppHost and the Aspire dashboard are absent in production. Diagnostics go to the local log,
and to Application Insights only when the user has switched it on.

## Development

```meta
related: [.devbook/arc42/05-building-block-view.md#development-harness, .devbook/arc42/06-runtime-view.md#development-run-with-playwright]
```

![Development](c4:development)

Everything runs on the developer's PC. The AppHost starts the application against a test data
folder outside OneDrive, so development and test runs never touch the real records.

## Build and Release

```meta
related: [.devbook/arc42/adr/0016-packaging-and-release.md, .devbook/arc42/adr/0007-package-management.md, .devbook/arc42/adr/0011-test-stack.md, .devbook/arc42/05-building-block-view.md#generated-model]
```

GitHub Actions runs these on Windows runners. None of the workflows exists yet; they arrive with
the first projects.

| Trigger | Runs |
| --- | --- |
| Pull request | Locked restore, build, every test level, the check on the generated C4 model, and the devbook check |
| Every night | The end-to-end journeys with their evidence, and CodeQL, GitHub's code scan |
| Release | Build and sign the MSIX, write the App Installer file, and publish both to GitHub Releases |

Dependabot will propose NuGet updates too. Once the pull request checks run, `main` accepts only a
pull request that passed them. The organization's pipeline also deploys to Azure, which Finance
leaves out.
