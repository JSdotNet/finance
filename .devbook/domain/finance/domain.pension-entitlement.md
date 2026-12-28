# Pension Entitlement

```meta
type: domain
```

## Pension Entitlement

```meta
type: aggregate
aliases: [PensionEntitlement, Pension fund, Fund, Pension pot]
related: [.devbook/domain/finance/domain.pension-entitlement.invariants.md#pension-entitlement, .devbook/domain/finance/features.pension.md#pension, .devbook/domain/finance/domain.pension-forecast.md#pension-forecast, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/tax-years.md, .devbook/architecture/05-building-block-view.md#integration-seam]
```

One pension the person has a right to: a workplace pension built up at one fund through one
employer, or the state pension. It has an identity of its own. It is a consistency boundary
because its pot, its expected amount, and the day they hold for come from one statement and
change together.

| Fact | Recorded or derived |
|---|---|
| [Pension Kind](#pension-kind) | Recorded. |
| Fund | Recorded: the name of the pension fund, for a workplace pension. |
| Employer | Recorded: the employer the pension was built up with, and whether that is the current one. |
| Pot balance | Recorded, where the fund states one. |
| [Transfer value](domain.md#transfer-value) | Recorded, where the fund states one. |
| Expected gross per year | Recorded: what the pension pays per year from the state pension age, before tax. |
| As-of day | Recorded: the day the figures hold for. |
| Gross per month | Derived from the expected gross per year. |

One fund can hold two entitlements, each built up with another employer. The figures reach
Finance from the pension overview the person downloads at mijnpensioenoverzicht.nl, through
the adapter of the
[Integration Seam](../../architecture/05-building-block-view.md#integration-seam). What that site
says about its amounts is in [Pension overview 2026](tax-years.md#pension-overview-2026).

The rules are on
[the invariants page](domain.pension-entitlement.invariants.md#pension-entitlement).

### Pension Kind

```meta
type: enum
aliases: [PensionKind]
related: [.devbook/domain/finance/domain.md#state-pension, .devbook/domain/finance/tax-years.md]
```

| Value | Meaning |
|---|---|
| Workplace pension | A pension built up at a pension fund through an employer. |
| State pension | The Dutch AOW, which the state pays from the state pension age. Its published amounts are in [State pension 2026](tax-years.md#state-pension-2026). |
