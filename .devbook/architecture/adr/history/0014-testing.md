# Testing History

```meta
related: [".devbook/architecture/adr/0014-testing.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0014. Was 0011, Test Stack. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: `Microsoft.Playwright` instead of `@playwright/test`, bUnit beside it, knockout tests for named rules, and a spike on the real Windows application. | One C# suite shares its language and runner with every other test, and the owner chose the spike before a web host. |
| 2026-11-25 | Proposed: xUnit v3 on Microsoft Testing Platform, NSubstitute instead of Moq, `@playwright/test` instead of Playwright for .NET, and `@axe-core/playwright`. | The organization's former ADR 0010 consolidated the testing guidance; Finance has no tests to migrate. |
| 2026-10-08 | Proposed: xUnit, Moq, Bogus, AwesomeAssertions, NetArchTest, and Playwright under Aspire. | Adopted from the organization's former testing recommendations. |
