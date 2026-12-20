# Tax Year

```meta
type: domain
```

## Tax Year

```meta
type: aggregate
aliases: [TaxYear, Rules of the tax year, Tax rules]
related: [.devbook/domain/finance/domain.tax-year.invariants.md#tax-year, .devbook/domain/finance/tax-years.md, .devbook/domain/finance/domain.pay-estimate.md#pay-estimate, .devbook/domain/finance/domain.annuity-room.md#annuity-room, .devbook/domain/finance/domain.annuity-deduction.md#annuity-deduction, .devbook/domain/finance/features.net-pay.md#net-pay, .devbook/domain/finance/features.pension.md#pension, .devbook/domain/finance/domain.charging-comparison.md#charging-comparison, .devbook/domain/finance/features.energy.md#energy, .devbook/domain/finance/domain.md#money]
```

The published rules of one calendar year for tax, pay, pension, and home energy. Finance reads them and
the person changes none of them. A tax year is identified by its year.

- **Why an aggregate:** the rules of one year are published together, apply together, and are
  replaced together. An estimate uses the rules of one year and mixes no two.
- **Why not plain reference data:** a year has a life of its own. A figure can start
  provisional and become final, and a new year arrives once its rules are published.

The values themselves, each with its official source, are on [Tax Years](tax-years.md). This
chapter says what a tax year holds, not what the numbers are. Every figure of
[2027](tax-years.md#2027) is provisional, and an estimate made with a provisional tax year
says so.

| Fact | Recorded or derived |
|---|---|
| Year | Recorded: the calendar year, which identifies the tax year. |
| [Box 1 Brackets](#box-1-bracket) | Recorded. |
| [Tax Credits](#tax-credit) | Recorded: the general tax credit and the labour tax credit. |
| [Bijtelling Rules](#bijtelling-rule) | Recorded. |
| Holiday pay minimum | Recorded: the statutory minimum share of gross pay. |
| [Annuity Rule](#annuity-rule) | Recorded. |
| [State Pension Figures](#state-pension-figures) | Recorded. |
| [Energy Rule](#energy-rule) | Recorded. |
| [Figure Status](#figure-status) | Recorded per figure. |
| Provisional year | Derived: a tax year is provisional while one of its figures is. |
| Box 1 tax on an income, and a tax credit for an income | Derived from the brackets and the credit steps. |

Other aggregates and services name a tax year by its year only. The rules are on
[the invariants page](domain.tax-year.invariants.md#tax-year).

### Box 1 Bracket

```meta
type: value-object
aliases: [Box1Bracket, Bracket, Tax bracket]
related: [.devbook/domain/finance/domain.md#box-1]
```

One slice of taxable [box 1](domain.md#box-1) income with the rate charged on it. It holds
where the slice starts, where it ends, and the rate. The highest bracket has no end. Two are
equal when all three are equal.

### Tax Credit

```meta
type: value-object
aliases: [TaxCredit, Heffingskorting]
```

An amount taken off the tax. It is built up and phased out in steps over an income, and each
step holds the income it starts at, a base amount, and a percentage. Two are equal when
their steps are equal.

| Credit | Measured on |
|---|---|
| General tax credit, the Dutch algemene heffingskorting | The total income of the tax return. |
| Labour tax credit, the Dutch arbeidskorting | The income from work. |

### Bijtelling Rule

```meta
type: value-object
aliases: [BijtellingRule]
related: [.devbook/domain/finance/domain.md#bijtelling, .devbook/domain/finance/domain.md#first-admission]
```

What a tax year charges as [bijtelling](domain.md#bijtelling) for one group of cars. It
holds the group, a rate, and for a reduced rate the cap up to which that rate applies. A
group is a kind of car and its year of
[first admission](domain.md#first-admission), within or past the term its first rate holds
for. Two are
equal when group, rate, and cap are equal.

### Annuity Rule

```meta
type: value-object
aliases: [AnnuityRule]
related: [.devbook/domain/finance/domain.annuity-room.md#annuity-room, .devbook/domain/finance/tax-years.md]
```

What a tax year gives for deducting deposits into a pension annuity. Two are equal when
every figure is equal.

| Figure | Used for |
|---|---|
| Room share, factor A multiplier, income ceiling, and franchise | The formula of the [Annuity Room](domain.annuity-room.md#annuity-room). |
| Highest jaarruimte | The most a room can be. |
| Reserve years and highest reserve | The [reserve room](domain.md#reserve-room). |
| Deposit deadline | The last day a deposit counts for the year. |

### State Pension Figures

```meta
type: value-object
aliases: [StatePensionFigures]
related: [.devbook/domain/finance/domain.md#state-pension, .devbook/domain/finance/tax-years.md]
```

What a tax year publishes on the [state pension](domain.md#state-pension): the gross amount
per month for a single person and for a person with a partner, the holiday allowance, and
the state pension age. Two are equal when every figure is equal.

### Energy Rule

```meta
type: value-object
aliases: [EnergyRule]
related: [.devbook/domain/finance/domain.md#net-metering, .devbook/domain/finance/domain.md#return-compensation, .devbook/domain/finance/tax-years.md]
```

What a tax year gives for the electricity a home returns to the grid. It holds whether
[net metering](domain.md#net-metering) applies in the year, and the lowest
[return compensation](domain.md#return-compensation) a supplier owes, as a share of the
supply price. Two are equal when both are equal.

The values are in [Net metering 2026](tax-years.md#net-metering-2026) and
[Net metering 2027](tax-years.md#net-metering-2027).

### Figure Status

```meta
type: enum
aliases: [FigureStatus]
```

| Value | Meaning |
|---|---|
| Final | The figure is fixed for the year. |
| Provisional | The official source still calls the figure provisional, the figure is not yet checked against the published text of the law, or it is derived from other figures. A final figure can replace it. |
