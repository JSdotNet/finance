# Wealth

```meta
type: requirements
```

## Wealth

```meta
type: requirements
related: [.devbook/domain/finance/features.wealth.md#wealth]
```

> What the [Wealth](features.wealth.md#wealth) feature promises. The sums behind the figures
> are invariants of [Net Worth](domain.net-worth.invariants.md#net-worth), and each part
> comes from the service of its own subject.

### Requirement: The page shows the assets

```meta
type: requirement
related: [.devbook/domain/finance/features.wealth.md#net-worth-without-the-house, .devbook/domain/finance/domain.md#assets, .devbook/domain/finance/domain.net-worth.invariants.md#invariant-the-assets-are-the-four-asset-groups-together]
```

The system SHALL show on Wealth the assets as one amount, and name the investments, the crypto holdings, the savings, and the pension pots as its parts.

#### Scenario: Assets in every group

- **Given** investments, crypto holdings, savings and pension pots on record
- **When** I open Wealth
- **Then** the page shows the assets as the four groups together
- **And** it names the four groups

### Requirement: The page shows the debts with their change

```meta
type: requirement
related: [.devbook/domain/finance/features.wealth.md#net-worth-without-the-house, .devbook/domain/finance/domain.md#outstanding-debt, .devbook/domain/finance/domain.repayment-plan.md#repayment-plan]
```

The system SHALL show on Wealth the outstanding debt, with its change since an earlier year on record.

#### Scenario: Running loans in two years

- **Given** running loans with balances in this year and an earlier year
- **When** I open Wealth
- **Then** the page shows the outstanding debt and its change since the earlier year

### Requirement: The page shows the net worth without the house

```meta
type: requirement
related: [.devbook/domain/finance/features.wealth.md#net-worth-without-the-house, .devbook/domain/finance/domain.net-worth.invariants.md#invariant-net-worth-is-the-assets-less-the-debts, .devbook/domain/finance/domain.net-worth.invariants.md#invariant-the-house-is-in-no-figure]
```

The system SHALL show on Wealth the assets less the outstanding debt as the net worth, and say that the value of the house is not counted.

#### Scenario: Debts above the assets

- **Given** an outstanding debt above the assets
- **When** I open Wealth
- **Then** the page shows a net worth below zero
- **And** it says the value of the house is not counted

#### Scenario: Assets above the debts

- **Given** assets above the outstanding debt
- **When** I open Wealth
- **Then** the page shows a net worth above zero

### Requirement: The page shows the debt-free year

```meta
type: requirement
related: [.devbook/domain/finance/features.wealth.md#debt-free-year, .devbook/domain/finance/domain.md#debt-free, .devbook/domain/finance/domain.repayment-plan.md#repayment-strategy]
```

The system SHALL show on Wealth the year in which the last loan is paid off under the repayment strategy the person picked, and name that strategy.

#### Scenario: The snowball is picked

- **Given** running loans and the snowball as repayment strategy
- **When** I open Wealth
- **Then** the page shows the debt-free year of the snowball and names the snowball

### Requirement: The balance sheet lists the assets and the loans

```meta
type: requirement
related: [.devbook/domain/finance/features.wealth.md#balance-sheet, .devbook/domain/finance/domain.md#balance-sheet, .devbook/domain/finance/domain.net-worth.md#net-worth]
```

The system SHALL list on the balance sheet each group of assets with its value, each running loan with its balance as a negative amount, and the net worth as the last line.

#### Scenario: Four asset groups and two loans

- **Given** assets in four groups and two running loans
- **When** I open Wealth
- **Then** the balance sheet lists four asset lines and two loan lines with negative amounts
- **And** its last line shows the net worth

### Requirement: A balance sheet line notes its latest change

```meta
type: requirement
related: [.devbook/domain/finance/features.wealth.md#balance-sheet, .devbook/domain/finance/domain.net-worth.md#net-worth]
```

The system SHALL show beside each asset line and each loan line of the balance sheet a note on its latest change.

#### Scenario: Pension pots from an earlier day

- **Given** pension pots whose figures hold for an earlier day
- **When** I open Wealth
- **Then** the pension pots line shows that day

#### Scenario: A loan with a balance for this month

- **Given** a running loan with a balance for this month
- **When** I open Wealth
- **Then** its line says the balance changed this month

### Requirement: A balance sheet line opens its screen

```meta
type: requirement
related: [.devbook/domain/finance/features.wealth.md#balance-sheet]
```

The system SHALL link each asset line and each loan line of the balance sheet to the screen that holds it.

#### Scenario: From the crypto line to Crypto

- **Given** the balance sheet with a crypto line
- **When** I follow the link of that line
- **Then** Crypto opens

#### Scenario: From a loan line to Debts & loans

- **Given** the balance sheet with a loan line
- **When** I follow the link of that line
- **Then** Debts & loans opens
