# Overview

```meta
type: requirements
```

## Overview

```meta
type: requirements
related: [.devbook/domain/finance/features.overview.md#overview]
```

> What the [Overview](features.overview.md#overview) feature promises. The key figures of
> the month are requirements of [Months](requirements.months.md#months). Every figure here
> comes from the service of its own subject, and [Deadlines](domain.deadlines.md#deadlines)
> gathers what is coming up.

### Requirement: The overview shows the investments at a glance

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#wealth-at-a-glance, .devbook/domain/finance/domain.investment-forecast.md#investment-forecast, .devbook/domain/finance/domain.invest-plan.md#invest-plan]
```

The system SHALL show on the overview the value of the investments, the platforms that hold them, and the monthly deposit of the invest plan.

#### Scenario: Investments at two platforms

- **Given** investment accounts at two platforms and an invest plan with a monthly deposit
- **When** I open the overview
- **Then** the investments tile shows their value, both platforms and the monthly deposit

### Requirement: The overview shows the crypto value at a glance

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#wealth-at-a-glance, .devbook/domain/finance/domain.crypto-portfolio.md#crypto-portfolio]
```

The system SHALL show on the overview the value of the crypto portfolio, with its change on the year before.

#### Scenario: Holdings with a value in two years

- **Given** crypto holdings with a value this year and the year before
- **When** I open the overview
- **Then** the crypto tile shows the portfolio value and its change on the year before

### Requirement: The overview shows the expected pension at a glance

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#wealth-at-a-glance, .devbook/domain/finance/domain.pension-forecast.md#pension-forecast]
```

The system SHALL show on the overview the expected net pension per month, with the pension pots and the state pension named beside it.

#### Scenario: Workplace pensions and a state pension

- **Given** workplace pensions with a pot balance and a state pension
- **When** I open the overview
- **Then** the pension tile shows the expected net pension per month
- **And** it shows the total of the pension pots and names the state pension

### Requirement: The overview shows the savings goals on track

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#wealth-at-a-glance, .devbook/domain/finance/domain.goal-progress.md#goal-progress]
```

The system SHALL show on the overview how many of the active savings goals are on track this month.

#### Scenario: Some goals on track

- **Given** active savings goals of which some are on track
- **When** I open the overview
- **Then** the savings goals tile shows the number on track out of the number of active goals

### Requirement: Coming up shows what each entry is about

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#coming-up, .devbook/domain/finance/domain.deadlines.md#deadline]
```

The system SHALL show for each entry under Coming up when it is due, what it is, the area it belongs to, and an amount.

#### Scenario: Reading an entry

- **Given** a deadline that Coming up lists
- **When** I open the overview
- **Then** its row shows when it is due, what it is, its area and an amount

### Requirement: Coming up lists the deposit deadline of the annuity room

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#coming-up, .devbook/domain/finance/features.pension.md#deposit-deadline, .devbook/domain/finance/domain.annuity-deduction.md#annuity-deduction, .devbook/domain/finance/tax-years.md]
```

The system SHALL list under Coming up the last day to deposit into a pension annuity for this deduction year, with the planned deposit.

#### Scenario: Room left for this year

Proved by: scenarios.md#the-overview-lists-the-deposit-deadline

### Requirement: Coming up lists an energy contract that is out of contract

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#coming-up, .devbook/domain/finance/features.energy.md#energy-contract, .devbook/domain/finance/domain.energy-summary.md#energy-summary]
```

The system SHALL list under Coming up, as due now, an energy contract that is out of contract, with the month its term ended and its per-month amount.

#### Scenario: An energy contract past its end date

- **Given** an active energy contract whose end date has passed
- **When** I open the overview
- **Then** Coming up lists the contract as due now, in the area Energy
- **And** the row shows the month its term ended and its per-month amount

### Requirement: Coming up lists the last day to switch health insurance

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#coming-up, .devbook/domain/finance/domain.subscription.md#contract-kind, .devbook/domain/finance/domain.subscription.invariants.md#invariant-a-health-insurance-ends-on-the-cancelling-deadline-of-its-year, .devbook/domain/finance/tax-years.md]
```

The system SHALL list under Coming up the last day for cancelling the health insurance for the coming year, with its per-month amount.

#### Scenario: An active health insurance

- **Given** an active health insurance
- **When** I open the overview
- **Then** Coming up lists the day its switch window closes, in the area Subscription
- **And** the row shows its per-month amount

### Requirement: Coming up lists a monthly cancellable subscription

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#coming-up, .devbook/domain/finance/domain.subscription.md#subscription-status]
```

The system SHALL list under Coming up, as due monthly, an active subscription with the status Monthly cancellable, with its per-month amount.

#### Scenario: A consumer subscription past its end date

- **Given** an active consumer subscription whose end date has passed
- **When** I open the overview
- **Then** Coming up lists it as monthly, with the month its term ended and its per-month amount

### Requirement: Coming up lists a contract end that lies ahead

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#coming-up, .devbook/domain/finance/domain.subscription.md#contract-term, .devbook/domain/finance/domain.subscription-summary.md#subscription-summary]
```

The system SHALL list under Coming up the end date of an active subscription whose fixed term ends ahead, with its per-month amount.

#### Scenario: A fixed term that ends ahead

- **Given** an active subscription with the status In contract
- **When** I open the overview
- **Then** Coming up lists its end date with its per-month amount

### Requirement: Coming up lists the next loan payoff

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#coming-up, .devbook/domain/finance/features.debts.md#repayment-strategy, .devbook/domain/finance/domain.repayment-plan.md#repayment-plan, .devbook/domain/finance/domain.deadlines.invariants.md#invariant-the-loan-payoff-is-the-next-one-under-the-strategy-the-person-picked]
```

The system SHALL list under Coming up the month the next loan is paid off under the picked repayment strategy, with the balance left.

#### Scenario: The snowball is picked

- **Given** two running loans and the snowball as repayment strategy
- **When** I open the overview
- **Then** Coming up lists the payoff month of the loan with the smallest balance
- **And** the row shows the balance left and names the loan that receives its payment next

#### Scenario: The regular schedule is picked

- **Given** two running loans and the regular schedule as repayment strategy
- **When** I open the overview
- **Then** Coming up lists the first payoff month under the regular schedule

### Requirement: A group page shows a tile for each screen of its group

```meta
type: requirement
related: [.devbook/domain/finance/features.overview.md#summary-tiles, .devbook/domain/finance/features.months.md#monthly-checklist, .devbook/domain/finance/features.planning.md#planning]
```

The system SHALL show on Monthly and on Planning a tile for each screen of the group, with a key figure of that screen.

#### Scenario: The tiles on Monthly

- **Given** an open month
- **When** I open the Monthly page
- **Then** a tile shows the financial room of the month and the year
- **And** a tile shows the subscriptions total and the needs-action count
- **And** a tile shows the energy payment and the contract status

#### Scenario: The tiles on Planning

- **Given** savings goals, pension entitlements and yearly rates on record
- **When** I open Planning
- **Then** tiles show the goals on track, the expected net pension with the gap and the real income gain
- **And** a tile shows the net pay with a lease car
