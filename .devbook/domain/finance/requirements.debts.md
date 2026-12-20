# Debts

```meta
type: requirements
```

## Debts

```meta
type: requirements
related: [.devbook/domain/finance/features.debts.md#debts]
```

> What the [Debts](features.debts.md#debts) feature promises. The words are those of
> [Loan](domain.loan.md#loan), and the sums behind the figures are invariants of
> [Repayment Plan](domain.repayment-plan.invariants.md#repayment-plan).

### Requirement: The table shows the facts of each loan

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#loans-table, .devbook/domain/finance/domain.loan.md#loan]
```

The system SHALL list each running loan with its lender, balance, interest rate, monthly payment, months left, end date, and interest left.

#### Scenario: A running loan

- **Given** a running loan
- **When** I open Debts & loans
- **Then** its row shows its lender, balance, interest rate, monthly payment, months left, end date and interest left

### Requirement: A paid-off loan stays in the table

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#loans-table, .devbook/domain/finance/domain.loan.md#loan-state]
```

The system SHALL keep a paid-off loan in the loans table with a balance of zero and the date it ended.

#### Scenario: A loan that was paid off

- **Given** a loan that is paid off
- **When** I open Debts & loans
- **Then** its row shows a balance of zero and the date it ended

### Requirement: The table totals the running loans

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#loans-table, .devbook/domain/finance/domain.repayment-plan.md#repayment-plan]
```

The system SHALL show under the loans a total of the balances, the monthly payments, and the interest left of the running loans.

#### Scenario: Two running loans and a paid-off loan

- **Given** two running loans and one paid-off loan
- **When** I open Debts & loans
- **Then** the total row adds up the balances, monthly payments and interest left of the two running loans

### Requirement: The outstanding debt is shown with its change

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#debt-figures, .devbook/domain/finance/domain.md#outstanding-debt, .devbook/domain/finance/domain.repayment-plan.invariants.md#invariant-the-change-in-debt-compares-with-the-start-of-the-year]
```

The system SHALL show the outstanding debt, with its change since 1 January of this year, on Debts & loans and on the overview.

#### Scenario: The debt on Debts & loans

- **Given** running loans with a balance at the start of this year
- **When** I open Debts & loans
- **Then** the page shows the outstanding debt and its change since 1 January of this year

#### Scenario: The debt on the overview

- **Given** running loans with a balance at the start of this year
- **When** I open the overview
- **Then** the key figures show the outstanding debt and its change since 1 January of this year

### Requirement: The monthly payment shows its interest

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#debt-figures, .devbook/domain/finance/domain.repayment-plan.invariants.md#invariant-paid-each-month-is-the-sum-of-the-monthly-payments]
```

The system SHALL show the amount paid on the running loans each month and the part of it that is interest.

#### Scenario: Running loans with interest

- **Given** two running loans that carry interest
- **When** I open Debts & loans
- **Then** the page shows the sum of their monthly payments and the interest in it

### Requirement: The person picks a repayment strategy

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#repayment-strategy, .devbook/domain/finance/domain.repayment-plan.md#repayment-strategy, .devbook/domain/finance/context.md#picked-repayment-strategy]
```

The system SHALL let the person pick the regular schedule or the snowball on Debts & loans, and keep that choice until the person picks the other.

#### Scenario: From the snowball to the regular schedule

- **Given** Debts & loans with the snowball picked
- **When** I pick Regular schedule
- **Then** the page shows the figures of the regular schedule

#### Scenario: The choice stays

- **Given** I picked Regular schedule on Debts & loans
- **When** I open Debts & loans again
- **Then** the page shows the figures of the regular schedule

### Requirement: The interest left follows the strategy

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#repayment-strategy, .devbook/domain/finance/domain.md#interest-left]
```

The system SHALL show the interest left under the repayment strategy that is picked.

#### Scenario: The snowball is picked

- **Given** running loans that the snowball pays off sooner than the regular schedule
- **When** I pick Snowball
- **Then** the interest left is lower than under the regular schedule

### Requirement: The debt-free year is compared across strategies

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#repayment-strategy, .devbook/domain/finance/domain.md#debt-free]
```

The system SHALL show the debt-free year under the strategy that is picked, with the debt-free year under the other strategy beside it.

#### Scenario: Both years side by side

- **Given** running loans and the snowball picked
- **When** I open Debts & loans
- **Then** the page shows the debt-free year with the snowball beside the debt-free year without it

### Requirement: The regular schedule says the snowball is off

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#repayment-strategy]
```

The system SHALL say, while the regular schedule is picked, that the snowball is off and that every loan runs to its own end date.

#### Scenario: The regular schedule is picked

- **Given** Debts & loans with the regular schedule picked
- **When** I look where the snowball stages stand
- **Then** a note says the snowball is off and how to switch to it

### Requirement: The forecast charts the debt to zero

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#repayment-forecast, .devbook/domain/finance/domain.repayment-plan.md#repayment-plan]
```

The system SHALL chart the outstanding debt per year from the first year on record to the debt-free year, with the actual balances and the regular schedule.

#### Scenario: The regular schedule in the chart

- **Given** running loans with balances since an earlier year
- **When** I pick Regular schedule
- **Then** the chart shows the actual debt so far and the regular schedule down to zero

### Requirement: The forecast adds the snowball when it is picked

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#repayment-forecast, .devbook/domain/finance/domain.md#snowball]
```

The system SHALL add the snowball to the forecast chart while the snowball is picked.

#### Scenario: The snowball in the chart

- **Given** running loans
- **When** I pick Snowball
- **Then** the chart shows the snowball beside the regular schedule

#### Scenario: The regular schedule alone

- **Given** running loans
- **When** I pick Regular schedule
- **Then** the chart shows no snowball

### Requirement: The snowball pays the smallest balance first

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#snowball, .devbook/domain/finance/domain.repayment-plan.invariants.md#invariant-the-snowball-rolls-a-freed-payment-to-the-smallest-balance]
```

The system SHALL forecast the snowball by adding the monthly payment of each paid-off loan to the running loan with the smallest balance.

#### Scenario: Two running loans

- **Given** two running loans with different balances
- **When** I pick Snowball
- **Then** the first stage puts the extra payment on the loan with the smaller balance

#### Scenario: A loan is paid off

- **Given** a snowball forecast in which one loan is paid off before another
- **When** I read the stage after that payoff
- **Then** the freed monthly payment is added to the payment of the loan that is left

### Requirement: The snowball adds the extra the person set

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#snowball, .devbook/domain/finance/context.md#snowball-extra, .devbook/domain/finance/domain.repayment-plan.invariants.md#invariant-the-snowball-starts-with-the-payments-of-loans-already-paid-off]
```

The system SHALL add the snowball extra the person set to the payments of paid-off loans in every month of the snowball forecast.

#### Scenario: An extra amount is set

- **Given** two running loans and a snowball extra per month
- **When** I pick Snowball
- **Then** the first stage puts that extra on the loan with the smaller balance

#### Scenario: No extra amount

- **Given** two running loans of which none is paid off
- **And** no snowball extra
- **When** I pick Snowball
- **Then** the first stage adds nothing to the payment of either loan

### Requirement: The snowball stages are listed

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#snowball]
```

The system SHALL list the stages of the snowball in time order, each with its period, the loan that receives the extra payment, and the amount that rolls on.

#### Scenario: Three running loans

- **Given** three running loans and the snowball picked
- **When** I open Debts & loans
- **Then** the stages name the three loans in the order of their balances

### Requirement: The snowball ends with what it wins

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#snowball, .devbook/domain/finance/domain.md#debt-free]
```

The system SHALL close the snowball stages with the debt-free year, the years won on the regular schedule, and the monthly amount that comes free.

#### Scenario: The last stage

- **Given** running loans and the snowball picked
- **When** I read the last snowball stage
- **Then** it shows the debt-free year, the years won and the monthly amount that comes free

### Requirement: The table shows the snowball payoff per loan

```meta
type: requirement
related: [.devbook/domain/finance/features.debts.md#snowball, .devbook/domain/finance/domain.repayment-plan.md#repayment-plan]
```

The system SHALL show for each running loan the year the snowball pays it off, while the snowball is picked.

#### Scenario: The snowball column

- **Given** running loans and the snowball picked
- **When** I open Debts & loans
- **Then** each running loan shows the year the snowball pays it off

#### Scenario: No snowball column on the regular schedule

- **Given** running loans
- **When** I pick Regular schedule
- **Then** the loans table shows no snowball year
