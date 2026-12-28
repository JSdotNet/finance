# Testing

```meta
rating: candidate
related: [.devbook/architecture/adr/0014-testing.md, .devbook/architecture/08-crosscutting-concepts.md#testability]
```

The one C# test set. [Testing](../architecture/adr/0014-testing.md) holds the reasons for every
choice here. No test exists yet, so every rating is `candidate`.

## xUnit v3

```meta
rating: candidate
type: framework
version: "4.0.3"
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/architecture/adr/0014-testing.md]
alternatives: ["NUnit", "MSTest"]
```

- **Used for** — every test, on Microsoft Testing Platform.
- **Why** — one framework and one runner cover every test, per
  [Testing](../architecture/adr/0014-testing.md).

## NSubstitute

```meta
rating: candidate
type: library
version: "6.2.0"
depends-on: [".devbook/tech/testing.md#xunit-v3"]
related: [.devbook/architecture/adr/0014-testing.md]
alternatives: ["Moq"]
```

- **Used for** — a stand-in for a port, where a test checks the interaction.
- **Why** — one library covers every test double.

## NSubstitute.Analyzers.CSharp

```meta
rating: candidate
type: package
version: "1.0.17"
depends-on: [".devbook/tech/testing.md#nsubstitute"]
related: [.devbook/architecture/adr/0014-testing.md]
```

- **Used for** — failing the build on a wrong NSubstitute call.
- **Why** — such a call otherwise passes and checks nothing.

## Bogus

```meta
rating: candidate
type: library
version: "35.6.5"
depends-on: [".devbook/tech/testing.md#xunit-v3"]
related: [.devbook/architecture/adr/0014-testing.md]
```

- **Used for** — made-up amounts, dates, and names in builders and in the leak test.
- **Why** — a fixed seed keeps generated values repeatable.

## AwesomeAssertions

```meta
rating: candidate
type: library
depends-on: [".devbook/tech/testing.md#xunit-v3"]
related: [.devbook/architecture/adr/0014-testing.md]
alternatives: ["FluentAssertions 8"]
```

- **Used for** — assertions that read as a sentence.
- **Why** — it stays under the Apache licence, and an assertion then reads as a sentence.

## FakeTimeProvider

```meta
rating: candidate
type: package
version: "11.0.0"
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/architecture/adr/0014-testing.md, .devbook/architecture/adr/0007-application-layer.md]
```

It comes in the package `Microsoft.Extensions.TimeProvider.Testing`.

- **Used for** — setting the time in a test.
- **Why** — code takes a `TimeProvider`, and this is its test version.

## JSdotNet.Domain.Testing

```meta
rating: candidate
type: package
version: "1.0.29"
depends-on: [".devbook/tech/testing.md#xunit-v3", ".devbook/tech/backend.md#jsdotnetdomain"]
related: [.devbook/architecture/adr/0006-domain-layer.md]
```

- **Used for** — the knockout test of each named rule.
- **Why** — it shows that a test fails when its rule is switched off.

## bUnit

```meta
rating: candidate
type: library
depends-on: [".devbook/tech/testing.md#xunit-v3", ".devbook/tech/desktop.md#blazor-hybrid"]
related: [.devbook/architecture/adr/0014-testing.md]
```

- **Used for** — the states of one component, without a window.
- **Why** — it is far cheaper than an end-to-end run.

## NetArchTest

```meta
rating: candidate
type: library
version: "1.3.2"
depends-on: [".devbook/tech/testing.md#xunit-v3"]
related: [.devbook/architecture/adr/0004-solution-structure.md]
alternatives: ["ArchUnitNET"]
```

- **Used for** — the module and folder boundaries.
- **Why** — it covers namespaces and references, which is all the boundaries need.

## Microsoft.Testing.Extensions.CodeCoverage

```meta
rating: candidate
type: package
depends-on: [".devbook/tech/testing.md#xunit-v3"]
related: [.devbook/architecture/adr/0014-testing.md]
```

- **Used for** — line coverage, shown as a trend and never a gate.
- **Why** — it is the coverage tool of Microsoft Testing Platform.

## Aspire Testing

```meta
rating: candidate
type: package
version: "17.0.0"
depends-on: [".devbook/tech/tooling.md#aspire", ".devbook/tech/testing.md#xunit-v3"]
related: [.devbook/architecture/adr/0014-testing.md, .devbook/architecture/adr/0003-aspire-configuration-and-infrastructure.md]
```

It comes in the package `Aspire.Hosting.Testing`.

- **Used for** — starting the AppHost for an end-to-end test, and in no other test.
- **Why** — a test then starts what a development run starts.

## Playwright for .NET

```meta
rating: candidate
type: library
depends-on: [".devbook/tech/testing.md#xunit-v3", ".devbook/tech/desktop.md#webview2", ".devbook/tech/testing.md#aspire-testing"]
related: [.devbook/architecture/adr/0014-testing.md#end-to-end-spike]
alternatives: ["Playwright Test in TypeScript", "WinAppDriver"]
```

- **Used for** — the end-to-end journeys in the Windows application, with an accessibility scan by
  axe.
- **Why** — it shares the language and runner of every other test. A spike proves it first.
