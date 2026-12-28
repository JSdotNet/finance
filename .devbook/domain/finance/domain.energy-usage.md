# Energy Usage

```meta
type: domain
```

## Energy Usage

```meta
type: aggregate
aliases: [EnergyUsage, Usage per contract year, Usage]
related: [.devbook/domain/finance/domain.energy-usage.invariants.md#energy-usage, .devbook/domain/finance/features.energy.md#energy, .devbook/domain/finance/domain.energy-summary.md#energy-summary, .devbook/domain/finance/domain.md#net-electricity, .devbook/domain/finance/domain.md#returned-electricity, .devbook/domain/finance/domain.md#year-month, .devbook/architecture/05-building-block-view.md#integration-seam]
```

The energy the person's home took in one contract year: the electricity used, the
electricity returned to the grid, and the gas used. It is identified by its
[Contract Year](#contract-year). It is a consistency boundary because the three quantities
are measured over the same year and change together.

| Fact | Recorded or derived |
|---|---|
| [Contract Year](#contract-year) | Recorded: it identifies the usage. |
| Electricity used | Recorded, in kilowatt-hours (kWh). |
| Electricity returned | Recorded, in kWh: the [returned electricity](domain.md#returned-electricity) of the year. |
| Gas used | Recorded, in cubic metres. |
| [Net electricity](domain.md#net-electricity) | Derived from the electricity used and returned. |

A meter reading import sets these figures. The file reaches the model through the adapter of
the [Integration Seam](../../architecture/05-building-block-view.md#integration-seam). Finance
reads no meter itself.

Other parts of the model refer to an energy usage by its contract year only. The rules are
on [the invariants page](domain.energy-usage.invariants.md#energy-usage).

### Contract Year

```meta
type: value-object
aliases: [ContractYear]
related: [.devbook/domain/finance/domain.md#year-month]
```

Twelve months in a row that run with the energy contract and not with the calendar. It holds
its first month as a [Year Month](domain.md#year-month). Two are equal when their first
month is equal.
