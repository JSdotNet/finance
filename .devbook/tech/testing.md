# Testing

```meta
rating: candidate
related: [.devbook/arc42/adr/0011-test-stack.md, .devbook/arc42/08-crosscutting-concepts.md#testability]
```

The one C# test set. [Test Stack](../arc42/adr/0011-test-stack.md) holds the reasons for every
choice here. No test exists yet, so every rating is `candidate`.

## xUnit v3

```meta
rating: candidate
type: framework
version: "v3"
depends-on: [".devbook/tech/shared.md#net"]
related: [.devbook/arc42/adr/0011-test-stack.md]
alternatives: ["NUnit", "MSTest"]
```

- **Used for** — every test, on Microsoft Testing Platform.
- **Why** — the organization's testing record names it.

## NSubstitute

```meta
rating: candidate
type: library
depends-on: [".devbook/tech/testing.md#xunit-v3"]
related: [.devbook/arc42/adr/0011-test-stack.md]
alternatives: ["Moq"]
```

- **Used for** — a stand-in for a port, where a test checks the interaction.
- **Why** — one library for test doubles, with analyzers that catch a wrong call.

## Bogus

```meta
rating: candidate
type: library
depends-on: [".devbook/tech/testing.md#xunit-v3"]
related: [.devbook/arc42/adr/0011-test-stack.md]
```

- **Used for** — made-up amounts, dates, and names in builders and in the leak test.
- **Why** — a fixed seed keeps generated values repeatable.

## AwesomeAssertions

```meta
rating: candidate
type: library
depends-on: [".devbook/tech/testing.md#xunit-v3"]
related: [.devbook/arc42/adr/0011-test-stack.md]
alternatives: ["FluentAssertions 8"]
```

- **Used for** — assertions that read as a sentence.
- **Why** — it stays under the Apache licence.

## JSdotNet.Domain.Testing

```meta
rating: candidate
type: package
depends-on: [".devbook/tech/testing.md#xunit-v3", ".devbook/tech/shared.md#jsdotnetdomain"]
related: [.devbook/arc42/adr/0014-domain-layer.md]
```

- **Used for** — the knockout test of each named rule.
- **Why** — it shows that a test fails when its rule is switched off.

## bUnit

```meta
rating: candidate
type: library
depends-on: [".devbook/tech/testing.md#xunit-v3", ".devbook/tech/desktop.md#blazor-hybrid"]
related: [.devbook/arc42/adr/0011-test-stack.md]
```

- **Used for** — the states of one component, without a window.
- **Why** — it is far cheaper than an end-to-end run.

## NetArchTest

```meta
rating: candidate
type: library
depends-on: [".devbook/tech/testing.md#xunit-v3"]
related: [.devbook/arc42/adr/0004-modularity.md]
alternatives: ["ArchUnitNET"]
```

- **Used for** — the module and folder boundaries.
- **Why** — it covers namespaces and references, which is all the boundaries need.

## Playwright for .NET

```meta
rating: candidate
type: library
depends-on: [".devbook/tech/testing.md#xunit-v3", ".devbook/tech/desktop.md#webview2", ".devbook/tech/tooling.md#aspire"]
related: [.devbook/arc42/adr/0011-test-stack.md#end-to-end-spike]
alternatives: ["Playwright Test in TypeScript", "WinAppDriver"]
```

- **Used for** — the end-to-end journeys in the Windows application, with an accessibility scan by
  axe.
- **Why** — it shares the language and runner of every other test. A spike proves it first.
