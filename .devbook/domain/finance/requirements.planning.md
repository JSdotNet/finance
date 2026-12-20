# Planning

```meta
type: requirements
```

## Planning

```meta
type: requirements
related: [.devbook/domain/finance/features.planning.md#planning]
```

> What the [Planning](features.planning.md#planning) feature promises. Each date and amount
> comes from the service of its own subject, through
> [Deadlines](domain.deadlines.md#deadlines). The dates the law sets are on
> [Tax Years](tax-years.md).

### Requirement: Each deadline shows its amount and its screen

```meta
type: requirement
related: [.devbook/domain/finance/features.planning.md#deadlines, .devbook/domain/finance/domain.deadlines.md#deadline]
```

The system SHALL list each deadline on Planning with when it falls, what it is, an amount, and a link to the screen that handles it.

#### Scenario: Reading a deadline

- **Given** a deadline that Planning lists
- **When** I open Planning
- **Then** its row shows when it falls, what it is and an amount

#### Scenario: From a deadline to its screen

- **Given** the deadline for the pension deposit
- **When** I follow its link
- **Then** Pension opens

### Requirement: Planning lists the deposit deadline of the annuity room

```meta
type: requirement
related: [.devbook/domain/finance/features.planning.md#deadlines, .devbook/domain/finance/features.pension.md#deposit-deadline, .devbook/domain/finance/domain.annuity-deduction.md#annuity-deduction, .devbook/domain/finance/tax-years.md]
```

The system SHALL list on Planning the last day to deposit into a pension annuity for this deduction year, with the planned deposit.

#### Scenario: Room left for this year

- **Given** an annuity room with room left for this year
- **When** I open Planning
- **Then** Deadlines lists the last day to deposit for this year
- **And** the row shows the planned deposit

### Requirement: Planning lists the last day to switch health insurance

```meta
type: requirement
related: [.devbook/domain/finance/features.planning.md#deadlines, .devbook/domain/finance/domain.subscription.md#contract-kind, .devbook/domain/finance/domain.subscription.invariants.md#invariant-a-health-insurance-ends-on-the-cancelling-deadline-of-its-year, .devbook/domain/finance/tax-years.md]
```

The system SHALL list on Planning the last day for cancelling the health insurance for the coming year, with its per-month amount.

#### Scenario: An active health insurance

- **Given** an active health insurance
- **When** I open Planning
- **Then** Deadlines lists the day its switch window closes with its per-month amount

### Requirement: The next review carries the raise that holds purchasing power

```meta
type: requirement
related: [.devbook/domain/finance/features.planning.md#salary-review, .devbook/domain/finance/features.inflation.md#keeping-pace, .devbook/domain/finance/domain.purchasing-power.md#purchasing-power]
```

The system SHALL list on Planning, for the next salary review, the raise that holds purchasing power and what that raise comes to per month.

#### Scenario: A yearly rate for the running year

- **Given** a yearly rate for the running year
- **When** I open Planning
- **Then** Deadlines lists the next review with the raise that holds purchasing power
- **And** the row shows what that raise comes to per month

### Requirement: Planning lists the month a goal is reached

```meta
type: requirement
related: [.devbook/domain/finance/features.planning.md#goals-reached, .devbook/domain/finance/domain.goal-progress.md#goal-progress, .devbook/domain/finance/domain.goal-progress.invariants.md#invariant-the-reach-month-follows-from-the-monthly-amount]
```

The system SHALL list on Planning, for a savings goal that has a reach month, that month and the amount still to go.

#### Scenario: A goal on its way

- **Given** an active savings goal with a target, a monthly amount and an amount to go
- **When** I open Planning
- **Then** Deadlines lists the month the goal is reached with the amount to go

#### Scenario: A goal that is funded

- **Given** a savings goal with the status Funded
- **When** I open Planning
- **Then** Deadlines lists no reach month for that goal
