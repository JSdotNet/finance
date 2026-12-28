# Pension

```meta
type: requirements
```

## Pension

```meta
type: requirements
related: [.devbook/domain/finance/features.pension.md#pension]
```

> What the [Pension](features.pension.md#pension) feature promises. The sums behind the
> figures are invariants of [Pension Forecast](domain.pension-forecast.invariants.md#pension-forecast),
> [Annuity Room](domain.annuity-room.invariants.md#annuity-room), and
> [Annuity Deduction](domain.annuity-deduction.invariants.md#annuity-deduction). Every rate,
> formula, and deadline belongs to a tax year, and its value and source are on
> [Tax Years](tax-years.md).
>
> The import of the pension overview waits on the format of the download, which is not
> settled. Until it is, neither that import nor the scheme inputs of the annuity room that
> come from it can be built.

### Requirement: The pension overview is imported from a file

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#pension-overview-import, .devbook/domain/finance/domain.pension-entitlement.md#pension-entitlement, .devbook/domain/finance/domain.pension-entitlement.invariants.md#invariant-an-import-sets-the-figures-of-an-entitlement-together, .devbook/domain/finance/domain.annuity-room.invariants.md#invariant-the-scheme-inputs-come-from-the-imported-pension-overview, .devbook/architecture/05-building-block-view.md#integration-seam]
```

The system SHALL let the person import the pension overview they downloaded at mijnpensioenoverzicht.nl, which sets the pension entitlements and the day their figures hold for.

#### Scenario: A first import

- **Given** no pension entitlements
- **When** I import my pension overview file
- **Then** the funds table lists the pensions from the file
- **And** the page shows the day the figures hold for

### Requirement: The pension overview sets the scheme inputs of the annuity room

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#pension-overview-import, .devbook/domain/finance/features.pension.md#annuity-room, .devbook/domain/finance/domain.annuity-room.invariants.md#invariant-the-scheme-inputs-come-from-the-imported-pension-overview]
```

The system SHALL take the scheme kind of an annuity room, and its factor A or pension premiums paid, from the pension overview the person imported.

#### Scenario: A scheme under the old pension rules

- **Given** a pension overview that gives a scheme under the old pension rules with its factor A
- **When** I import that pension overview
- **Then** the annuity room holds that scheme kind and that factor A

#### Scenario: A scheme under the new pension law

- **Given** a pension overview that gives a scheme under the new pension law with the premiums paid
- **When** I import that pension overview
- **Then** the annuity room holds that scheme kind and those premiums

### Requirement: The pensions are listed

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#funds-and-state-pension, .devbook/domain/finance/domain.pension-entitlement.md#pension-entitlement]
```

The system SHALL list each pension entitlement with its fund, its employer, its pot balance, its transfer value, and its expected gross amount per year and per month.

#### Scenario: A workplace pension with a transfer value

- **Given** a workplace pension with a pot balance and a transfer value
- **When** I open Pension
- **Then** its row shows the fund, employer, pot balance, transfer value and both gross amounts

#### Scenario: Two pensions at one fund

- **Given** two workplace pensions at one fund, built up with two employers
- **When** I open Pension
- **Then** the table lists two rows for that fund, one per employer

### Requirement: The state pension has its own row

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#funds-and-state-pension, .devbook/domain/finance/domain.pension-entitlement.md#pension-kind, .devbook/domain/finance/domain.pension-entitlement.invariants.md#invariant-a-state-pension-holds-no-pot]
```

The system SHALL list the state pension among the pensions with its expected gross amounts, and without a pot balance or a transfer value.

#### Scenario: A state pension on record

- **Given** a state pension entitlement
- **When** I open Pension
- **Then** its row shows the gross amount per year and per month and no pot balance

### Requirement: The pensions are totalled

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#funds-and-state-pension, .devbook/domain/finance/domain.pension-forecast.invariants.md#invariant-the-expected-gross-is-the-sum-of-the-entitlements]
```

The system SHALL total under the pensions the pot balances and the expected gross amounts.

#### Scenario: Several pensions

- **Given** two workplace pensions and a state pension
- **When** I open Pension
- **Then** a total row shows the sum of the pot balances and the sum of the gross amounts

### Requirement: The page shows the pension pots

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#funds-and-state-pension, .devbook/domain/finance/domain.pension-forecast.invariants.md#invariant-the-pension-pots-are-the-sum-of-the-pot-balances]
```

The system SHALL show on Pension the pension pots together, the number of funds, and the day the figures hold for.

#### Scenario: Pots at several funds

- **Given** workplace pensions with a pot balance
- **When** I open Pension
- **Then** the page shows the total of the pots, the number of funds and the as-of day

### Requirement: The sources of the expected gross are shown

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#funds-and-state-pension, .devbook/domain/finance/domain.pension-forecast.md#pension-forecast]
```

The system SHALL show how the expected gross pension per year divides over the state pension and each workplace pension.

#### Scenario: A state pension and two workplace pensions

- **Given** a state pension and two workplace pensions
- **When** I open Pension
- **Then** the page shows the gross amount per year of each of the three sources

### Requirement: The page shows the expected net pension

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#expected-net-and-target, .devbook/domain/finance/domain.pension-forecast.md#pension-forecast]
```

The system SHALL show on Pension the expected net pension per month, with the expected gross per year beside it.

#### Scenario: Pensions on record

- **Given** pension entitlements with expected gross amounts
- **When** I open Pension
- **Then** the page shows the expected net per month and the expected gross per year

### Requirement: The target stands beside the expected net

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#expected-net-and-target, .devbook/domain/finance/domain.md#pension-target, .devbook/domain/finance/domain.md#pension-gap]
```

The system SHALL show the pension target with the share of today's net income it stands for, and the pension gap per month before own savings.

#### Scenario: An expected net below the target

- **Given** an expected net per month below the pension target
- **When** I open Pension
- **Then** the page shows the target, its share of my net income and the gap per month
- **And** it says the gap is before own savings

### Requirement: The page shows the own pension savings

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#own-pension-savings, .devbook/domain/finance/domain.md#pension-annuity, .devbook/domain/finance/domain.investment-account.md#investment-kind]
```

The system SHALL show for the person's pension annuity the deposit per month, the planned deposit per year, and whether the refund is put back in.

#### Scenario: A pension annuity with a planned deposit

- **Given** a pension annuity with a deposit per month
- **And** an annuity room with a planned deposit
- **When** I open Pension
- **Then** the page shows the deposit per month and the planned deposit per year

### Requirement: The own pension savings are forecast

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#own-pension-savings, .devbook/domain/finance/domain.pension-forecast.invariants.md#invariant-the-own-pension-savings-grow-with-deposits-refunds-and-a-return]
```

The system SHALL draw what the own pension savings can grow to by the pension date, with the expected return, a range, and the amount paid in.

#### Scenario: A pension annuity with deposits

- **Given** a pension annuity with a deposit per month
- **When** I open Pension
- **Then** the chart names the expected value at the pension date, its range and the amount paid in

### Requirement: The annuity room is worked out from the year before

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#annuity-room, .devbook/domain/finance/domain.annuity-room.invariants.md#invariant-the-room-is-worked-out-from-the-year-before, .devbook/domain/finance/tax-years.md]
```

The system SHALL work out the annuity room of a deduction year from the income and the pension accrual of the year before, with the formula the tax year gives for the person's pension scheme.

#### Scenario: A scheme under the old pension rules

- **Given** an annuity room for a scheme under the old pension rules
- **And** the income and factor A of the year before
- **When** I open Pension
- **Then** the room takes factor A off, at the multiplier of the tax year

#### Scenario: A scheme under the new pension law

- **Given** an annuity room for a scheme under the new pension law
- **And** the income and the pension premiums paid of the year before
- **When** I open Pension
- **Then** the room takes the premiums paid off

#### Scenario: A scheme whose premium rises with age

- **Given** an annuity room for a scheme whose premium rises with age
- **And** the jaarruimte amount of the pension statement
- **When** I open Pension
- **Then** the room is the amount of the pension statement

### Requirement: The room names the years it rests on

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#annuity-room, .devbook/domain/finance/domain.md#deduction-year]
```

The system SHALL show with the annuity room its deduction year, and say that it was worked out from the figures of the year before.

#### Scenario: Reading the room

- **Given** an annuity room for this year
- **When** I open Pension
- **Then** the room names this year as its deduction year
- **And** it names the year before as the year of its figures

### Requirement: The page shows the room left and the planned deposit

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#annuity-room, .devbook/domain/finance/domain.annuity-room.invariants.md#invariant-the-room-left-is-the-room-less-the-deposits-of-the-year]
```

The system SHALL show on Pension the annuity room left for the deduction year and the deposit the person plans.

#### Scenario: Room left near the end of the year

Proved by: scenarios.md#pension-shows-the-room-left-and-the-expected-refund

### Requirement: The deposits of the year come from the bank transactions

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#annuity-room, .devbook/domain/banking/features.transactions.md#category-roles, .devbook/domain/finance/domain.annuity-deduction.invariants.md#invariant-the-deposits-of-a-year-are-its-bank-transactions-into-a-pension-annuity, .devbook/domain/finance/domain.annuity-deduction.invariants.md#invariant-a-category-marks-a-transaction-as-a-deposit-into-a-pension-annuity]
```

The system SHALL count as deposited in a deduction year the bank transactions of that year in the cost category with the role Pension deposit.

#### Scenario: A deposit is imported

- **Given** an annuity room with room left for this year
- **And** a transaction of this year in the cost category with the role Pension deposit
- **When** I open Pension
- **Then** the room left is lower by the amount of that transaction

#### Scenario: A transaction of another category

- **Given** a transaction of this year in a cost category without the role Pension deposit
- **When** I open Pension
- **Then** the room left does not count that transaction

### Requirement: The refund runs through the brackets

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#tax-refund-estimate, .devbook/domain/finance/domain.annuity-deduction.invariants.md#invariant-the-refund-is-the-difference-between-two-tax-sums, .devbook/domain/finance/tax-years.md]
```

The system SHALL estimate the tax refund of the planned deposit as the box 1 tax of the deduction year without the deposit, less that tax with the deposit deducted.

#### Scenario: The refund of the planned deposit

Proved by: scenarios.md#pension-shows-the-room-left-and-the-expected-refund

#### Scenario: A deposit that crosses a bracket

- **Given** a taxable income above the start of a box 1 bracket
- **And** a planned deposit that brings it below that start
- **When** I open Pension
- **Then** the refund counts each part of the deposit at the rate of its own bracket

#### Scenario: A deposit inside one bracket

- **Given** a taxable income that stays in one box 1 bracket with the deposit deducted
- **When** I open Pension
- **Then** the refund is the deposit at the rate of that bracket

#### Scenario: A deposit above the room

- **Given** a planned deposit above the room left plus the reserve room
- **When** I open Pension
- **Then** the refund covers the deductible part of the deposit only

### Requirement: The refund is named as an estimate of a tax year

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#tax-refund-estimate, .devbook/domain/finance/domain.tax-year.md#tax-year]
```

The system SHALL say with the tax refund that it is an estimate, and name the tax year whose rules it was worked out with.

#### Scenario: Reading the refund

- **Given** a planned deposit with an estimated refund
- **When** I open Pension
- **Then** the refund is marked as an estimate and names its tax year

### Requirement: A provisional tax year is named with the room and the refund

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#tax-refund-estimate, .devbook/domain/finance/domain.tax-year.md#figure-status, .devbook/domain/finance/domain.annuity-deduction.invariants.md#invariant-a-refund-of-a-provisional-tax-year-is-provisional, .devbook/domain/finance/tax-years.md]
```

The system SHALL say with the annuity room and the tax refund that they are provisional while the tax year whose rules they use is provisional.

#### Scenario: A provisional tax year

- **Given** an annuity room whose tax year is provisional
- **When** I open Pension
- **Then** the room and the refund are each marked as provisional

#### Scenario: A final tax year

- **Given** an annuity room whose tax year holds final figures only
- **When** I open Pension
- **Then** neither the room nor the refund is marked as provisional

### Requirement: The page shows the deposit deadline

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#deposit-deadline, .devbook/domain/finance/domain.annuity-deduction.invariants.md#invariant-the-deadline-is-the-last-day-of-the-deduction-year, .devbook/domain/finance/tax-years.md]
```

The system SHALL show on Pension the last day a deposit counts for the deduction year, and say that it is then deducted in that year's tax return.

#### Scenario: The deadline of this year

Proved by: scenarios.md#pension-shows-the-room-left-and-the-expected-refund

### Requirement: Unused room is shown as reserve

```meta
type: requirement
related: [.devbook/domain/finance/features.pension.md#reserve-room, .devbook/domain/finance/domain.annuity-deduction.invariants.md#invariant-the-reserve-room-is-the-unused-room-of-the-years-the-tax-year-names, .devbook/domain/finance/tax-years.md]
```

The system SHALL show the reserve room of earlier years, and say for how many years unused annuity room stays usable.

#### Scenario: Unused room in an earlier year

- **Given** an annuity room of an earlier year with room left
- **And** that year is among the years the tax year names
- **When** I open Pension
- **Then** the page shows that room as reserve room

#### Scenario: A year that is too long ago

- **Given** an annuity room with room left from before the years the tax year names
- **When** I open Pension
- **Then** the reserve room leaves that year out
