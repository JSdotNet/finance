# Testing

```meta
date: 2026-12-24
related: [.devbook/arc42/08-crosscutting-concepts.md#testability, .devbook/arc42/adr/0004-solution-structure.md, .devbook/arc42/adr/0006-domain-layer.md, .devbook/arc42/adr/0003-aspire-configuration-and-infrastructure.md, .devbook/arc42/adr/0010-frontend.md, .devbook/domain/finance/scenarios.md]
```

Every test proves one written claim at the lowest level that shows it, in one C# test set on xUnit
v3. Only end-to-end tests start the application, through Aspire, and they drive the real Windows
application.

## Compared with the Default

```meta
```

Adapted from the organization's [0014: Testing](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0014-testing.md):

| Default | Finance |
| --- | --- |
| Integration tests host an Api with `WebApplicationFactory` | They call a handler through the pipeline |
| Real dependencies in throwaway containers | A real temporary folder; no container runtime |
| End-to-end tests drive a browser on the web host | They drive WebView2 in the Windows application, after a spike |
| A knockout test per rule | Per rule that refuses; calculations get table tests |
| No assertion library named | AwesomeAssertions |
| No accessibility check named | axe, in the end-to-end suite |

The levels, the tools, red first, coverage without a gate, and the evidence branch are as written.

## Why

```meta
```

- Requirements are proved fast by calling a handler, so journeys stay few. A red run names the rule
  that broke.
- One language and one runner cover every test, and CI needs no Node toolchain.
- Mocking the file system would hide the bugs an integration test exists to find.
- The real application proves the MAUI shell too, which a browser host leaves out.
- bUnit shows a component's states, such as the save indicator, without a window.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Playwright Test in TypeScript | A second language and toolchain beside a Blazor application. |
| A web test host from the start | It leaves out the MAUI shell. It is the fallback. |
| Moq | NSubstitute fills the same role, and one library is enough. |
| NUnit or MSTest | Both would work, but the organization uses xUnit v3. |
| FluentAssertions 8 or later | Its licence is free for non-commercial use only. |
| Coverage as a gate | It counts lines that ran, not claims that are proved. |
| WinAppDriver or UI Automation | They drive native controls, not the UI inside WebView2. |

## Consequences

```meta
```

- A knockout switches a whole rule off, so a wrong boundary needs a test at its edge values.
- Every online source needs a fake adapter and a stand-in project.
- End-to-end tests need a Windows runner with a desktop session.
- WebView2's debugging port is open in debug and test runs only. A released build never opens it.
- Devbook's `scenario-derive` skill writes Playwright Test specs, so Finance writes its journey
  classes by hand.

## How to Apply

```meta
```

| Level | Proves | Drives through |
| --- | --- | --- |
| Static | Structure and boundaries | The compiler, analyzers, and NetArchTest |
| Unit | Refusals and calculations | A type's public methods |
| Component | What one component shows per state | bUnit |
| Handler | Requirements and their scenarios | The handler, its ports faked |
| Integration | Files, adapters, the pipeline, and crash recovery | A temporary folder and recorded answers |
| End to end | The [journeys](../../domain/finance/scenarios.md) | Playwright on the Windows application |

- **Red first.** A new test is run and seen to fail before the change that makes it pass.
- **Doubles.** NSubstitute stands in for a port where a test checks an interaction, with its
  analyzers on. Bogus builds test data, and `FakeTimeProvider` stands in for time.
- **Rule proofs.** Each named rule has a `[ProofFact]` knockout test from `JSdotNet.Domain.Testing`.
- **Counts may gate, timings never.** Wall-clock time is measured at night and opens an issue.
- **Testing level.** Finance starts at devbook's level 1. It moves to level 2, where each requirement
  links its proof, once the first journey works.

### Test Harness

| Stand-in | Where | Used by |
| --- | --- | --- |
| A `Fake…` adapter per source | `Finance.IntegrationTests` | Integration tests, in process |
| `Finance.Harness.Bunq`, `.CryptoPrices`, `.Cbs` | `src/Harness/` | The AppHost, for local runs and end-to-end tests |

A stand-in answers from scripted cases: a success, a refusal, a timeout. It never ships.

## End-to-end Spike

```meta
related: [.devbook/arc42/11-risks-and-technical-debt.md#open-questions, .devbook/arc42/06-runtime-view.md#development-run-with-playwright]
```

Driving a MAUI application this way is unproven here, so a spike comes with the first projects.
Aspire starts the Windows application with WebView2's debugging port open, and Playwright attaches to
it over the Chrome DevTools Protocol (CDP). The spike runs "Nothing imported yet", the shortest
journey, on the developer's PC and in CI.

- **Reliable in both places:** every journey runs in the Windows application, and no web host is
  built.
- **Not reliable:** a test host, `Finance.App.Web`, renders the same components in a browser, as the
  default does.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Takes the number and structure of the organization's record 0014. Was 0011, Test Stack. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: `Microsoft.Playwright` instead of `@playwright/test`, bUnit beside it, knockout tests for named rules, and a spike on the real Windows application. | The organization's [ADR 0014](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0014-testing.md) moved to one C# suite, and the owner chose the spike before a web host. |
| 2026-11-25 | Proposed: xUnit v3 on Microsoft Testing Platform, NSubstitute instead of Moq, `@playwright/test` instead of Playwright for .NET, and `@axe-core/playwright`. | The organization's former ADR 0010 consolidated the testing guidance; Finance has no tests to migrate. |
| 2026-10-08 | Proposed: xUnit, Moq, Bogus, AwesomeAssertions, NetArchTest, and Playwright under Aspire. | Adopted from the organization's former testing recommendations. |
