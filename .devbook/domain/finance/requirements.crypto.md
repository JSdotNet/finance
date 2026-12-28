# Crypto

```meta
type: requirements
```

## Crypto

```meta
type: requirements
related: [.devbook/domain/finance/features.crypto.md#crypto]
```

> What the [Crypto](features.crypto.md#crypto) feature promises. The words are those of
> [Crypto Holding](domain.crypto-holding.md#crypto-holding), and the sums behind the figures
> are invariants of [Crypto Portfolio](domain.crypto-portfolio.invariants.md#crypto-portfolio)
> and [Price Refresh](domain.price-refresh.invariants.md#price-refresh).

### Requirement: The page shows the portfolio value

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#portfolio-value, .devbook/domain/finance/domain.crypto-portfolio.invariants.md#invariant-the-portfolio-value-is-the-sum-of-the-holdings]
```

The system SHALL show on Crypto the value of all holdings together, with its change on the year before.

#### Scenario: Holdings with a value in two years

- **Given** holdings that had a value last year and have one now
- **When** I open Crypto
- **Then** the page shows the portfolio value and its change on the year before

### Requirement: The holdings are listed per platform

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#holdings-and-targets, .devbook/domain/finance/domain.crypto-holding.md#crypto-holding]
```

The system SHALL list each holding under its platform with its asset, amount, value, target price, value at target, and multiple.

#### Scenario: A holding with a target price

- **Given** a holding with an amount and a target price
- **When** I open Crypto
- **Then** its row shows the asset, amount, value, target price, value at target and multiple

#### Scenario: A holding without a target price

- **Given** a holding with no target price
- **When** I open Crypto
- **Then** its row shows the value and no target price

### Requirement: The holdings say how old their values are

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#holdings-and-targets, .devbook/domain/finance/domain.crypto-holding.md#holding-valuation]
```

The system SHALL show under the holdings the day their values were last entered, with the pointer to refresh the prices.

#### Scenario: Values entered some time ago

- **Given** holdings whose values I entered on an earlier day
- **When** I open Crypto
- **Then** a note under the holdings names that day and points to Refresh prices

### Requirement: The targets are named as the person's own

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#holdings-and-targets, .devbook/domain/finance/domain.crypto-holding.md#target-price]
```

The system SHALL say on Crypto that the targets are the person's own estimates and not forecasts.

#### Scenario: Holdings with target prices

- **Given** holdings with target prices
- **When** I open Crypto
- **Then** the page says the targets are my own estimates and not forecasts

### Requirement: The targets are added up

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#if-targets-are-hit, .devbook/domain/finance/domain.md#value-at-target, .devbook/domain/finance/domain.md#multiple]
```

The system SHALL show what the portfolio comes to if every target is hit, with that total as a multiple of today's value.

#### Scenario: Targets above today's prices

- **Given** holdings whose target prices are above today's prices
- **When** I open Crypto
- **Then** the page shows the total at target and its multiple of the portfolio value

### Requirement: Each platform shows its value and share

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#by-platform, .devbook/domain/finance/domain.crypto-portfolio.invariants.md#invariant-a-platforms-share-is-its-value-against-the-portfolio]
```

The system SHALL show per platform the value of its holdings and its share of the portfolio value.

#### Scenario: Holdings at two platforms

- **Given** holdings at two platforms
- **When** I open Crypto
- **Then** each platform shows its value and its share of the portfolio

### Requirement: The years stand side by side

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#year-on-year, .devbook/domain/finance/domain.crypto-portfolio.md#crypto-portfolio]
```

The system SHALL show the portfolio value of each year on record side by side.

#### Scenario: Three years on record

- **Given** holdings with values in three years
- **When** I open Crypto
- **Then** the page shows the portfolio value of each of the three years

### Requirement: The page shows the interest of a platform

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#interest-and-card-cashback, .devbook/domain/finance/domain.crypto-holding.md#crypto-holding]
```

The system SHALL show per year the interest a platform pays, with the interest rate and the balance it is paid on.

#### Scenario: A holding that earns interest

- **Given** a holding that earns interest at a platform
- **When** I open Crypto
- **Then** the page shows the interest per year, the rate and the balance

### Requirement: The page shows the card cashback of a platform

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#interest-and-card-cashback, .devbook/domain/finance/domain.md#cashback]
```

The system SHALL show per year the cashback of a platform's payment card, with the platform that pays it.

#### Scenario: A platform with a cashback card

- **Given** a platform whose payment card pays cashback
- **When** I open Crypto
- **Then** the page shows the card cashback per year and names the platform

### Requirement: A refresh sets the values from current prices

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#price-refresh, .devbook/domain/finance/domain.price-refresh.md#price-refresh, .devbook/architecture/05-building-block-view.md#integration-seam]
```

The system SHALL set the value of the holdings from the prices of the price service when the person chooses Refresh prices and the service answers.

#### Scenario: The price service answers

- **Given** a holding with an amount
- **And** a price service that answers
- **When** I choose Refresh prices
- **Then** the holding shows its amount at the new price as its value

### Requirement: A failed refresh changes nothing

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#price-refresh, .devbook/domain/finance/domain.price-refresh.invariants.md#invariant-a-refresh-that-fails-adds-no-valuation]
```

The system SHALL leave the value of every holding as it was when a price refresh fails.

#### Scenario: The price service does not answer

Proved by: scenarios.md#the-failed-refresh-is-named-and-nothing-changed

### Requirement: A failed refresh is named

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#price-refresh, .devbook/design/interaction-guidelines.md#error-states, .devbook/architecture/adr/0007-application-layer.md]
```

The system SHALL say in an error on Crypto that the prices could not be refreshed, what failed, the day of the last entry, and that nothing was changed.

#### Scenario: The error after a failed refresh

Proved by: scenarios.md#the-failed-refresh-is-named-and-nothing-changed

### Requirement: A failed refresh can be tried again

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#price-refresh]
```

The system SHALL offer Try again in the refresh error, which starts the price refresh again.

#### Scenario: The person tries again

- **Given** the error of a failed price refresh
- **When** I choose Try again
- **Then** Finance asks the price service for the prices again

### Requirement: A price service that is down blocks nothing

```meta
type: requirement
related: [.devbook/domain/finance/features.crypto.md#price-refresh, .devbook/architecture/08-crosscutting-concepts.md#external-integration]
```

The system SHALL keep Crypto and every other page usable while the price service does not answer.

#### Scenario: Working on after a failed refresh

- **Given** a price refresh that failed
- **When** I open another page
- **Then** that page shows its figures as before
