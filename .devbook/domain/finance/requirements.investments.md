# Investments

```meta
type: requirements
```

## Investments

```meta
type: requirements
related: [.devbook/domain/finance/features.investments.md#investments]
```

> What the [Investments](features.investments.md#investments) feature promises. The words are
> those of [Invest Plan](domain.invest-plan.md#invest-plan) and
> [Investment Account](domain.investment-account.md#investment-account), and the sums behind
> the figures are invariants of
> [Investment Forecast](domain.investment-forecast.invariants.md#investment-forecast).

### Requirement: The page shows what was paid in

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#paid-in-and-value, .devbook/domain/finance/domain.md#paid-in]
```

The system SHALL show on Investments the amount paid in so far, with the monthly deposit and the lump sums it is made of.

#### Scenario: Monthly deposits and a lump sum

- **Given** an invest plan with a monthly deposit and one lump sum paid in
- **When** I open Investments
- **Then** the page shows the amount paid in, the monthly deposit and the lump sum

### Requirement: The page shows the value and the gain

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#paid-in-and-value, .devbook/domain/finance/domain.investment-forecast.invariants.md#invariant-the-gain-is-the-value-less-the-paid-in-amount]
```

The system SHALL show on Investments the value of the investments and the gain, which is that value less the amount paid in.

#### Scenario: A value above the paid-in amount

- **Given** investments whose value is above the amount paid in
- **When** I open Investments
- **Then** the page shows the value and the difference as a gain

### Requirement: An estimated value says so

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#paid-in-and-value, .devbook/domain/finance/domain.invest-plan.md#return-scenarios]
```

The system SHALL mark the value of the investments as an estimate at the expected return while no investment account holds an imported value.

#### Scenario: No platform is imported yet

- **Given** investment accounts that hold no imported value
- **When** I open Investments
- **Then** the value names the expected return it was estimated at

### Requirement: The plan shows its share of the net income

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#invest-plan, .devbook/domain/finance/domain.md#net-income]
```

The system SHALL show the plan's monthly deposit with its share of the net income per month.

#### Scenario: A plan with a monthly deposit

- **Given** an invest plan with a monthly deposit
- **When** I open Investments
- **Then** the page shows the monthly deposit and its share of the net income

### Requirement: The person sets the plan

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#invest-plan, .devbook/domain/finance/domain.invest-plan.md#invest-plan]
```

The system SHALL let the person set the plan's monthly deposit, its yearly increase, an extra lump sum, and the low, expected, and high yearly return.

#### Scenario: The plan form

- **Given** the Investments page
- **When** I look at the plan
- **Then** I can change the monthly deposit, the yearly increase, the extra lump sum and the three returns

### Requirement: The forecast follows the plan as it is typed

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#invest-plan, .devbook/domain/finance/domain.investment-forecast.md#investment-forecast]
```

The system SHALL redraw the growth scenarios and the forecast figures while the person changes the plan.

#### Scenario: A higher monthly deposit

- **Given** the plan on Investments
- **When** I type a higher monthly deposit
- **Then** the growth scenarios and the end value follow the new deposit

### Requirement: The chart draws the three returns

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#growth-scenarios, .devbook/domain/finance/domain.invest-plan.md#return-scenarios]
```

The system SHALL draw per year the paid-in amount and the value of the investments under the low, the expected, and the high return.

#### Scenario: Three returns in the plan

- **Given** an invest plan with a low, an expected and a high return
- **When** I open Investments
- **Then** the chart draws the paid-in amount and one line per return

### Requirement: The forecast names its end value and range

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#growth-scenarios, .devbook/domain/finance/domain.investment-forecast.invariants.md#invariant-the-range-runs-from-the-low-to-the-high-return]
```

The system SHALL show the value at the end of the forecast under the expected return, with the values under the low and the high return as its range.

#### Scenario: The end of the forecast

- **Given** an invest plan with three returns
- **When** I open Investments
- **Then** the page shows the end month, the value at the expected return and the range

### Requirement: The platforms are listed

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#platforms, .devbook/domain/finance/domain.investment-account.md#investment-account]
```

The system SHALL list each investment account with its platform, its product, its deposit per month, its value, and the day of its last import.

#### Scenario: An imported account

- **Given** an investment account with an imported value
- **When** I open Investments
- **Then** its row shows the platform, product, deposit per month, value and day of last import

### Requirement: An account whose import is old says so

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#platforms, .devbook/domain/finance/domain.md#not-updated, .devbook/domain/finance/domain.investment-account.invariants.md#invariant-an-account-is-not-updated-once-its-import-is-older-than-the-staleness-period]
```

The system SHALL show an investment account as Not updated when its last import is older than the staleness period.

#### Scenario: An old import

- **Given** an investment account whose last import is older than the staleness period
- **When** I open Investments
- **Then** its row shows Not updated

#### Scenario: A recent import

- **Given** an investment account whose last import lies within the staleness period
- **When** I open Investments
- **Then** its row does not show Not updated

### Requirement: An account that was never imported says so

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#platforms, .devbook/domain/finance/domain.investment-account.md#imported-value]
```

The system SHALL show an investment account without an imported value as Not imported yet, with Never as its last import and the offer to import a CSV.

#### Scenario: An account without an import

- **Given** an investment account that holds no imported value
- **When** I open Investments
- **Then** its row shows Not imported yet and Never
- **And** it offers Import CSV

### Requirement: A CSV import sets the value

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#platforms, .devbook/domain/finance/domain.investment-account.invariants.md#invariant-an-investment-account-holds-the-value-of-its-latest-import, .devbook/architecture/05-building-block-view.md#integration-seam]
```

The system SHALL set an investment account's value and the day of its last import from the CSV export the person picks for it.

#### Scenario: The first import of an account

- **Given** an investment account shown as Not imported yet
- **When** I import the platform's CSV export from its row
- **Then** the row shows the imported value and the day of the import

### Requirement: A pension annuity points to Pension

```meta
type: requirement
related: [.devbook/domain/finance/features.investments.md#pension-annuity-among-the-platforms, .devbook/domain/finance/domain.investment-account.md#investment-kind]
```

The system SHALL show an investment account of the kind Pension annuity with a pointer to Pension in place of a value, and without a CSV import.

#### Scenario: A pension annuity at a platform

- **Given** an investment account of the kind Pension annuity
- **When** I open Investments
- **Then** its row shows its deposits and See Pension
- **And** it offers no Import CSV
