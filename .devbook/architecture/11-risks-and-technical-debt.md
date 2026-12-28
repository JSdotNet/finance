# 11. Risks and Technical Debt

```meta
```

## Risks

```meta
related: [.devbook/architecture/adr/0005-persistence.md, .devbook/architecture/adr/0006-domain-layer.md, .devbook/architecture/adr/0016-setting-up-mcp.md]
```

| # | Risk | Mitigation direction |
| --- | --- | --- |
| R1 | A second PC opens the data folder, although only one is supported. | Unsupported, per [Persistence](adr/0005-persistence.md). Finance says so at first start and gives no warning later. |
| R2 | OneDrive's Files On-Demand leaves a file as an online-only placeholder, and opening it offline fails. | Ask the user to keep the folder available offline. Report a clear error for an unreadable file. |
| R3 | The records grow beyond what loading everything at start handles comfortably. | Measure against Q6 in [10](10-quality-requirements.md#quality-scenarios). The file split of [Persistence](adr/0005-persistence.md) allows loading older months later. |
| R4 | Financial data sits unencrypted in OneDrive. Anyone with access to either account can read it. | None beyond the two accounts, per [Security](adr/0011-security.md). The user has not accepted this yet: see O13. |
| R5 | MAUI Blazor Hybrid adds tooling weight, and Playwright's CDP attach to WebView2 may prove brittle. | [The spike](adr/0014-testing.md#end-to-end-spike) tests this first. `Finance.App.Web` is the fallback. |
| R6 | Immutable aggregates are still a proposal, on trial in Finance. | Judge the trial after the first journey, per [Domain Layer](adr/0006-domain-layer.md#proposed). |
| R7 | An agent acts on text it reads, such as a payment description, and changes the budget. | No tool returns a bank line, and every change needs the user's confirmation. |
| R8 | `Aspire.Hosting.Maui` is in preview and may change or stop. | Only development depends on it. |

- **R1 consequence:** OneDrive keeps both versions as a conflict copy, or Finance loads stale data.
  A copy of Finance left open on one PC can also overwrite a newer file from the other. OneDrive then
  sees one edit after another and makes no conflict copy, so nobody notices the loss.

## Open Questions

```meta
related: [.devbook/architecture/05-building-block-view.md#integration-seam, .devbook/architecture/adr/0014-testing.md#end-to-end-spike, .devbook/architecture/adr/0005-persistence.md]
```

A question keeps its number, and an answered one leaves the table.

| # | Question | Owner |
| --- | --- | --- |
| O2 | Is `Finance.App.Web` built, or does Playwright on the Windows application suffice? | [The spike](adr/0014-testing.md#end-to-end-spike) |
| O7 | Does every bunq plan offer a personal API key, and does a wildcard key carry conditions? bunq's docs do not say. | The user, in the bunq app |
| O9 | How long does a bunq session last before the app's auto-logout ends it? The docs give no absolute figure. | First implementation |
| O10 | Which RSA key size does bunq's installation accept? The docs do not state one. | First implementation |
| O11 | Does a bunq payment carry a booking date and a value date, or only `created`? | First implementation |
| O12 | Which columns does RegioBank's CSV export carry, and does it give a balance? | The user, with a sample export |
| O13 | Does the user accept R4, or do the files need encryption or Finance a password? | The user |

## Technical Debt

```meta
```

No code exists yet, so Finance carries no technical debt. Debt records will go under `tdr/`
with an index, and this section will link to that index.
