# Pension

```meta
type: features
```

## Pension

```meta
type: feature
aliases: [Pension and jaarruimte]
related: [.devbook/domain/finance/requirements.pension.md#pension, .devbook/domain/finance/domain.pension-entitlement.md#pension-entitlement, .devbook/domain/finance/domain.pension-forecast.md#pension-forecast, .devbook/domain/finance/domain.annuity-room.md#annuity-room, .devbook/domain/finance/domain.annuity-deduction.md#annuity-deduction, .devbook/domain/finance/tax-years.md, .devbook/domain/finance/scenarios.md#use-the-jaarruimte-before-year-end]
demo: [.devbook/design/finance-app.demo.html#pension]
```

```mermaid
flowchart LR
    I[Import the pension overview] --> E[See the funds and the state pension]
    E --> N[Read the expected net against the target]
    N --> S[Follow the own pension savings]
    S --> J[Use the annuity room before the deadline]
```

The person sees what pension they can expect: the workplace pensions at each fund, the state
pension, and their own pension savings. Finance sets the expected net pension against a
target the person chose, and shows the gap.

The own savings go into a pension annuity. A deposit into it is tax-deductible up to the
jaarruimte, the room a year gives for it. Finance works out that room and an estimate of the
refund from the rules of the tax year, and shows the last day to deposit. It files no tax
return and gives no advice.

### Pension overview import

```meta
type: sub-feature
related: [.devbook/architecture/05-building-block-view.md#integration-seam]
demo: [.devbook/design/finance-app.demo.html#pension]
```

The person downloads their pension overview at mijnpensioenoverzicht.nl and imports the file.
The funds, their amounts, and the day the figures hold for come from it. So do the facts the
annuity room needs: the kind of pension scheme, and factor A or the premiums paid.

### Funds and state pension

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#pension/funds, .devbook/design/finance-app.demo.html#pension/sources]
```

A table lists each pension with its fund, its employer, its pot balance, and its transfer
value. It also gives what the pension is expected to pay per year and per month. The state
pension has its own row. A bar shows how the expected gross per year divides over the
sources.

### Expected net and target

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#pension]
```

The page shows the expected net pension per month beside a target: a share of the net income
of today, which the person sets. The gap between the two is what the own pension savings
have to cover.

### Own pension savings

```meta
type: sub-feature
related: [.devbook/domain/finance/features.investments.md#pension-annuity-among-the-platforms]
demo: [.devbook/design/finance-app.demo.html#pension/own-savings]
```

The page shows the person's pension annuity: the deposit per month, the planned deposit per
year, and whether the refund is put back in. A chart draws what the savings can grow to by
the pension date, with a range and the amount paid in.

### Annuity room

```meta
type: sub-feature
related: [.devbook/domain/finance/tax-years.md, .devbook/domain/finance/domain.annuity-room.md#annuity-room, .devbook/domain/banking/features.transactions.md#category-roles]
demo: [.devbook/design/finance-app.demo.html#pension/jaarruimte, .devbook/design/finance-app.demo.html#pension/jaarruimte-kpi]
```

The page shows the annuity room of the deduction year, what is left of it, and the deposit
the person plans. The room follows from the income and the pension accrual of the year
before, by the formula that fits the person's pension scheme. What was deposited this year
comes from the bank transactions the person filed as pension deposits.

### Reserve room

```meta
type: sub-feature
related: [.devbook/domain/finance/tax-years.md, .devbook/domain/finance/domain.md#reserve-room]
demo: [.devbook/design/finance-app.demo.html#pension/jaarruimte]
```

Room that a year left unused stays usable for a number of later years, as
reserveringsruimte. The page shows that reserve and says how long unused room stays usable.

### Tax refund estimate

```meta
type: sub-feature
related: [.devbook/domain/finance/tax-years.md, .devbook/domain/finance/features.months.md#extra-income]
demo: [.devbook/design/finance-app.demo.html#pension/jaarruimte, .devbook/design/finance-app.demo.html#pension/jaarruimte-kpi]
```

Beside the planned deposit stands the tax refund it is expected to bring. Finance works the
refund out through the box 1 brackets of the deduction year, so a deposit that crosses a
bracket counts at two rates. The page names the tax year, and says the figure is an estimate
and whether that year is provisional.

### Deposit deadline

```meta
type: sub-feature
related: [.devbook/domain/finance/tax-years.md]
demo: [.devbook/design/finance-app.demo.html#pension/jaarruimte, .devbook/design/finance-app.demo.html#walkthrough/use-jaarruimte-before-year-end]
```

A deposit counts in the year it is paid. The page shows the last day a deposit still counts
for the deduction year, so the person can act before the year ends.
