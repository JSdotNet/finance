# Testing

```meta
date: 2026-12-24
related: [.devbook/architecture/08-crosscutting-concepts.md#testability, .devbook/architecture/adr/0004-solution-structure.md, .devbook/architecture/adr/0006-domain-layer.md, .devbook/architecture/adr/0003-aspire-configuration-and-infrastructure.md, .devbook/architecture/adr/0010-frontend.md, .devbook/domain/finance/scenarios.md]
```

Every test proves one written claim at the lowest level that shows it, in one C# test set on xUnit
v3. Only end-to-end tests start the application, through Aspire, and they drive the real Windows
application.

## Why

```meta
```

- Requirements are proved fast by calling a handler, so journeys stay few. A red run names the rule
  that broke.
- One language and one runner cover every test, and CI needs no Node toolchain.
- Starting everything for a test of one module is slow and unreliable.
- A reviewer reads test names, evidence, and the trace from a claim to its proof, not every test body.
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
| NUnit or MSTest | Both would work, but `JSdotNet.Domain.Testing` builds on xUnit v3. |
| FluentAssertions 8 or later | Its licence is free for non-commercial use only. |
| Integration tests that start the whole AppHost | Slow and unreliable for a test of one module. |
| Mutation testing | A knockout per rule answers the question that matters, without a second tool. |
| Coverage as a gate | It counts lines that ran, not claims that are proved. |
| WinAppDriver or UI Automation | They drive native controls, not the UI inside WebView2. |
| A mocked file system in integration tests | It hides bugs in mapping, reading, and migration. |
| Azure App Testing, with browsers in the cloud | Finance runs on the PC under Aspire, so a remote browser needs it exposed. |

## Consequences

```meta
```

- A knockout switches a whole rule off, so a wrong boundary needs a test at its edge values.
- Code outside the named rules has no proof that its test would fail.
- The nightly run needs the right to push to `evidence/main`.
- A slower run is noticed the night after the merge that caused it.
- Every online source needs a fake adapter and a stand-in project.
- End-to-end tests are slower than every other level.
- The testing builder cannot replace a service inside the application it starts.
- Each evidence recipe Finance adopts is upkeep.
- End-to-end tests need a Windows runner with a desktop session.
- WebView2's debugging port is open in debug and test runs only. A released build never opens it.
- Devbook's `scenario-derive` skill writes Playwright Test specs, so Finance writes its journey
  classes by hand.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| Integration tests call an API through `WebApplicationFactory` | They call a handler through the pipeline | Finance has no API. |
| Real dependencies in throwaway containers | A real temporary folder | Files are the only store, so no container runtime is needed. |
| End-to-end tests drive a browser on the web host | They drive WebView2 in the Windows application | That also proves the MAUI shell. [The spike](#end-to-end-spike) decides. |
| A knockout test per rule | Per rule that refuses; a calculation gets a table test | A knockout test says nothing about a figure. |
| A count of database statements per request | None | Finance has no database. |
| No assertion library is named | AwesomeAssertions | An assertion then reads as a sentence. |
| A `perf-evidence` recipe, and an SLO in production for wall-clock time | None | Finance has no benchmark yet and no service in production. |
| No accessibility check is named | axe, in the end-to-end suite | [Accessibility](../../design/accessibility.md) is a goal of the design. |

## How to Apply

```meta
```

The box says how much a level knows of the code: white all of it, grey a part, black nothing.

| Level | Box | Proves | Drives through |
| --- | --- | --- | --- |
| Static | White | Structure, boundaries, and impossible states | The compiler, analyzers, and NetArchTest |
| Unit | White | Refusals and calculations | A type's public methods |
| Component | Grey | What one component shows per state, the events it raises, and where a form shows an error | bUnit |
| Handler | Grey | Requirements and their scenarios | The handler without the pipeline, its ports faked |
| Integration | Grey | Files, adapters, the pipeline, and crash recovery | A temporary folder and recorded answers |
| End to end | Black | The [journeys](../../domain/finance/scenarios.md) and the wiring | Playwright on the Windows application |
| Exploratory | Black | What nobody wrote down yet | A person or an agent on the running application |

A finding of the exploratory level becomes a written claim first and then a test.

- **One claim per test.** A claim is a requirement, an invariant, a contract, a structure rule, or a
  quality scenario the devbook writes down. A test that no claim names is not added.
- **The lowest level wins.** A requirement is proved at its handler, with one test per scenario, in the
  module's unit test project. An integration test proves it only when the claim is about a file, an
  adapter, or a wiring rule. A journey is added only for a flow Finance would be broken without. When two
  levels could prove a claim, the lower one does.
- **Red first.** A new test is run and seen to fail before the change that makes it pass. That failing
  run is kept as evidence.
- **Runner.** Every test runs on xUnit v3 with Microsoft Testing Platform.
- **Component tests.** They are unit tests, in `Finance.App.Components.UnitTests`. There is one test per
  state a component can show. Layout, styling, and real
  JavaScript stay in the end-to-end suite.
- **Doubles.** NSubstitute stands in for a port where a test checks an interaction. Its analyzers,
  `NSubstitute.Analyzers.CSharp`, come along, so a wrong substitute call fails the build. Bogus builds test data, and `FakeTimeProvider` stands in for time.
- **Rule proofs.** Each named rule has a `[ProofFact]` knockout test from `JSdotNet.Domain.Testing`, per
  [Domain Rules](../building-blocks/domain-rules.md#a-proof). A rule with a limit also gets tests at its
  edge values, because a knockout cannot tell `<` from `<=`.
- **Structure.** NetArchTest holds the [dependency rules](0004-solution-structure.md#dependency-rules). A
  rule there changes in the same pull request as the record behind it.
- **Coverage is reported, never a gate.** `Microsoft.Testing.Extensions.CodeCoverage` collects it.
- **Counts may gate, timings never.** A count that is the same on every run, such as files written per
  save or memory allocated, may fail a pull request. Wall-clock time is measured at night, and a slower run opens an issue.

### How a Test Is Written

- Every test marks `// Arrange`, `// Act`, and `// Assert`, and has one act.
- A builder creates a test object. A test never builds an aggregate itself when a builder exists.
- Bogus gets a fixed seed wherever a test asserts on a generated value.
- `[Theory]` covers variations, such as the known inputs and outputs of a calculation.
- A behaviour gets a normal case, a refusal, and an edge case.
- A real domain object is preferred over a substitute.

| Test | Its name |
| --- | --- |
| Unit | `Should_ExpectedBehavior_When_State` |
| Handler | The title of the scenario it proves |
| Integration | `Scenario_ShouldOutcome_WhenCondition` |
| Architecture | `ModuleOrLayer_Should_EnforcePolicy` |

### Integration Tests

- They start one module with its real pipeline and storage, on a temporary folder per test.
- They assert on the result and on the files, never on a private detail.
- A test of a module replaces the online sources with `Fake…` adapters. A test of an adapter runs the
  real adapter against recorded answers. Neither starts the AppHost.
- A save that is stopped between two steps proves the
  [recovery after a crash](0005-persistence.md#saving-several-files-as-one).

### End-to-End Tests

These are the only tests that run through Aspire. One xUnit fixture starts the AppHost once per run, with
`DistributedApplicationTestingBuilder` from `Aspire.Hosting.Testing`. The suite holds three guarantees:

1. **Its own ports.** The testing builder picks random ports, so a run never meets a port in use.
2. **No fixed address.** The fixture asks Aspire for what it needs to know, such as the address of a
   stand-in.
3. **An error fails the run.** The fixture collects every error in the application's log and in the
   browser console. It fails the run on either, even when the screen looks right.

Every call to Aspire has a timeout, the dashboard stays off, and the fixture stops everything at the end. The core of it:

```csharp
public sealed class AppFixture : IAsyncLifetime
{
    private readonly ErrorLog _errors = new(); // a thread-safe ILoggerProvider that keeps every error; Add takes one too
    private DistributedApplication _app = null!;
    private IPlaywright _playwright = null!;
    private IBrowser _browser = null!;

    public string RepoRoot { get; } = /* the worktree root */;
    public IPage Page { get; private set; } = null!;

    public async ValueTask InitializeAsync()
    {
        using var timeout = new CancellationTokenSource(TimeSpan.FromMinutes(2));
        var builder = await DistributedApplicationTestingBuilder.CreateAsync<Projects.Finance_AppHost>(timeout.Token);
        foreach (var resource in builder.Resources.OfType<IResourceWithEnvironment>().ToList())
            builder.CreateResourceBuilder(resource)
                .WithEnvironment("Logging__Console__LogToStandardErrorThreshold", "Error");
        builder.Services.AddLogging(logging => logging.AddProvider(_errors));
        _app = await builder.BuildAsync(timeout.Token);
        await _app.StartAsync(timeout.Token);

        _playwright = await Playwright.CreateAsync();
        // The spike settles how the application starts, when it is ready, and what its debugging address is.
        _browser = await _playwright.Chromium.ConnectOverCDPAsync(DebuggingAddress());
        Page = _browser.Contexts[0].Pages[0]; // WebView2 already has one page open
        Page.Console += (_, message) => { if (message.Type == "error") _errors.Add(message.Text); };
        Page.PageError += (_, error) => _errors.Add(error);
    }

    public Task<IPage> NewPageAsync(string journey)
    {
        // Apply the setup fields of the journey; throw on one the suite cannot set up.
        return Task.FromResult(Page); // WebView2 has one page, so every journey gets that one
    }

    public async ValueTask DisposeAsync()
    {
        await _browser.DisposeAsync();
        _playwright.Dispose();
        await _app.DisposeAsync();
        Assert.Empty(_errors.Entries);
    }
}
```

It is registered with `[assembly: AssemblyFixture(typeof(AppFixture))]`. The journeys of the devbook use
this suite, not a second one: devbook's `journey-run` recipe for xUnit takes `RepoRoot` and `NewPageAsync`
from the fixture.

### Evidence

- The nightly run publishes its evidence to the branch `evidence/main`, which shares no history with
  `main`. It keeps only the latest run, and nothing is committed to a branch with code.
- Every run writes a `manifest.json` that lists each item with its claim, kind, path, and outcome. A pull
  request's Evidence section and the devbook viewer read only that file.
- The recipes sit in `.agents/skills/`: `test-evidence`, `journey-run`, `proof`, `publish-evidence`,
  `pr-evidence`, and `notify-evidence`. The first projects change them to this suite.
- The `proof` recipe is replaced by the one that ships in the `JSdotNet.Domain.Testing` package.

### Testing Level

`policy.testing.level` in `.devbook/config.json` decides which findings block a pull request. Below its
level a finding only warns. Each level builds on the one before:

| Level | Name | Adds |
| --- | --- | --- |
| 1 | Foundation | The test set above on every pull request; a crossed boundary or a banned API fails the build |
| 2 | Traceable | Every requirement and invariant links its proof, linked tests ran and passed, and the red run is recorded |
| 3 | Reviewable | Test names match their scenarios, key flows have journeys with screenshots, and the C4 model matches the code |
| 4 | Guarded | Every proof is shown to fail without its claim, and journeys, budgets, and benchmarks run at night |

Finance starts at level 1. It moves to level 2 once the first journey works.

### Test Harness

| Stand-in | Where | Used by |
| --- | --- | --- |
| A `Fake…` adapter per source | `Finance.IntegrationTests` | Integration tests, in process |
| `Finance.Harness.Bunq`, `.CryptoPrices`, `.Cbs` | `src/Harness/` | The AppHost, for local runs and end-to-end tests |

```text
src/Harness/
  Finance.Harness.Bunq/          answers like bunq, from scripted cases
tests/Finance.IntegrationTests/
  Fakes/                         one Fake… adapter per source, in memory
```

The AppHost adds each stand-in and passes its address to the application, as
[AppHost](0003-aspire-configuration-and-infrastructure.md#apphost) shows.

- A stand-in answers from scripted cases: a success, a refusal, a timeout. A test or a person picks the
  case, so a failure is easy to repeat. It never ships.
- A `Fake…` adapter implements the module's own port and records what it received. A test then asserts on
  the call.
- NSubstitute is for unit tests only. An integration test uses a `Fake…` adapter.
- The files are never faked, because Finance owns them.

### Further Reading

- [xUnit v3 with Microsoft Testing Platform](https://xunit.net/docs/getting-started/v3/microsoft-testing-platform)
- [Playwright for .NET](https://playwright.dev/dotnet/) and [bUnit](https://bunit.dev/)
- [Code coverage on Microsoft Testing Platform](https://learn.microsoft.com/dotnet/core/testing/microsoft-testing-platform-code-coverage)
- [Aspire testing overview](https://aspire.dev/testing/overview/)

## End-to-end Spike

```meta
related: [.devbook/architecture/11-risks-and-technical-debt.md#open-questions, .devbook/architecture/06-runtime-view.md#development-run-with-playwright]
```

Driving a MAUI application this way is unproven here, so a spike comes with the first projects.
Aspire starts the Windows application with WebView2's debugging port open, and Playwright attaches to
it over the Chrome DevTools Protocol (CDP). The spike runs "Nothing imported yet", the shortest
journey, on the developer's PC and in CI.

- **Reliable in both places:** every journey runs in the Windows application, and no web host is
  built.
- **Not reliable:** a test host, `Finance.App.Web`, renders the same components in a browser.
