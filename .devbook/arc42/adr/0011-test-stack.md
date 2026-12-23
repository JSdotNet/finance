# Test Stack

```meta
date: 2026-12-23
related: [.devbook/arc42/08-crosscutting-concepts.md#testability, .devbook/arc42/adr/0004-modularity.md, .devbook/arc42/adr/0001-desktop-stack.md, .devbook/arc42/adr/0006-orchestration.md, .devbook/arc42/adr/0014-domain-layer.md, .devbook/domain/finance/scenarios.md]
```

Finance has one C# test set on xUnit v3, as the organization's
[ADR 0014: Testing](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0014-testing.md)
sets out. Every test proves one written claim at the lowest level that shows it. Only end-to-end
tests start the application, through Aspire, and they drive the real Windows application.

| Need | Tool |
| --- | --- |
| Test framework | xUnit v3 on Microsoft Testing Platform |
| Test doubles of an interface | NSubstitute, with its analyzers |
| Test data | Bogus builders, with a fixed seed where a test asserts a generated value |
| Time | `FakeTimeProvider` |
| Assertions | AwesomeAssertions |
| Knockout tests of named rules | `JSdotNet.Domain.Testing` |
| One component in memory | bUnit |
| Architecture rules | NetArchTest |
| End to end | `Microsoft.Playwright`, over the Chrome DevTools Protocol (CDP) into WebView2 |
| Accessibility checks | axe, in the end-to-end suite |

## Why

```meta
related: [.devbook/domain/finance/scenarios.md, .devbook/arc42/11-risks-and-technical-debt.md#open-questions]
```

- These are the choices whose reversal rewrites every test. One language and one runner mean a
  developer reads any test without switching idioms, and CI needs no Node toolchain.
- The requirements are written already. Most are proved fast by calling a handler with its
  storage faked, so a red run names the rule that broke.
- The [journeys](../../domain/finance/scenarios.md) are the end-to-end set. They stay few,
  because each one starts the whole application.
- bUnit shows a component's states, such as the save indicator or an empty first run, without a
  window.
- NSubstitute is used only where a test checks an interaction with a port. A test of the
  model uses real objects.
- AwesomeAssertions reads as a sentence and gives clear failure messages. It is the
  Apache-licensed continuation of FluentAssertions 7. ADR 0014 names no assertion library.
- NetArchTest states the rules of [the modularity record](0004-modularity.md) as tests.
- Finance keeps no database, so ADR 0014's throwaway containers do not apply. Storage is tested
  against a real temporary folder instead, and nothing mocks the file system.
- A new test library needs its own decision. The stack stays small on purpose.

## End-to-end Spike

```meta
related: [.devbook/arc42/11-risks-and-technical-debt.md#open-questions, .devbook/arc42/06-runtime-view.md#development-run-with-playwright]
```

Driving a MAUI application this way is unproven here, so a spike comes with the first projects.
Aspire starts the Windows application with WebView2's debugging port open, and Playwright attaches
to it. The spike runs "Nothing imported yet", the shortest journey, on the developer's PC and in
CI.

- **Reliable in both places:** every journey runs in the Windows application, and no web host is
  built.
- **Not reliable:** a test host, `Finance.App.Web`, renders the same components in a browser.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Playwright Test in TypeScript | A second language and toolchain beside a Blazor application. |
| A web test host from the start | It leaves out the MAUI shell, so it proves less. It is the fallback. |
| Aspire alone as the UI driver | Aspire starts a MAUI application but has no way to operate its screens. |
| NUnit or MSTest | Both would work. ADR 0014 names xUnit v3, and switching later rewrites every test attribute. |
| Moq | NSubstitute fills the same role, and one library is enough. |
| FluentAssertions 8 or later | Version 8 moved to the Xceed licence, free only for non-commercial use. |
| ArchUnitNET | It can express richer rules, but NetArchTest covers namespaces and references, which is all Finance's boundaries need. |
| WinAppDriver or UI Automation | They drive native controls, not the Razor UI inside WebView2. |

## Consequences

```meta
```

- The debugging port is open in debug and test runs only. A released build never opens it.
- End-to-end tests need a Windows runner with a desktop session.
- Devbook's `scenario-derive` skill writes Playwright Test specs, so Finance writes its journey classes by
  hand.
- Finance starts at devbook's testing level 1. It moves to level 2, where each requirement links
  its proof, once the first journey works.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-23 | Proposed: `Microsoft.Playwright` instead of `@playwright/test`, bUnit beside it, knockout tests for named rules, and a spike on the real Windows application. | The organization's [ADR 0014](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0014-testing.md) moved to one C# suite, and the owner chose the spike before a web host. |
| 2026-11-25 | Proposed: xUnit v3 on Microsoft Testing Platform, NSubstitute instead of Moq, `@playwright/test` instead of Playwright for .NET, and `@axe-core/playwright`. | The organization's former ADR 0010 consolidated the testing guidance; Finance has no tests to migrate. |
| 2026-10-08 | Proposed: xUnit, Moq, Bogus, AwesomeAssertions, NetArchTest, and Playwright under Aspire. | Adopted from the organization's former testing recommendations. |
