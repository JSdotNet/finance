# Net pay

```meta
type: requirements
```

## Net pay

```meta
type: requirements
related: [.devbook/domain/finance/features.net-pay.md#net-pay]
```

> What the [Net pay](features.net-pay.md#net-pay) feature promises. The sums behind the
> figures are invariants of [Pay Estimate](domain.pay-estimate.invariants.md#pay-estimate).
> Every rate, cap, and term belongs to a tax year, and its value and source are on
> [Tax Years](tax-years.md).

### Requirement: The estimate names its tax year

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#net-pay, .devbook/domain/finance/domain.tax-year.md#tax-year, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-an-estimate-uses-the-rules-of-one-tax-year]
```

The system SHALL name on Net pay the tax year whose rules the estimate uses.

#### Scenario: Opening Net pay

- **Given** the rules of the current tax year
- **When** I open Net pay
- **Then** the page names that tax year above the estimate and above the bijtelling rules

### Requirement: A provisional tax year is named as provisional

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#estimate-and-its-limits, .devbook/domain/finance/domain.tax-year.md#figure-status, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-an-estimate-of-a-provisional-tax-year-is-provisional, .devbook/domain/finance/tax-years.md]
```

The system SHALL say on Net pay that the estimate is provisional while the tax year whose rules it uses is provisional.

#### Scenario: A provisional tax year

- **Given** the rules of a tax year that is provisional
- **When** I open Net pay
- **Then** the page marks the estimate as provisional beside the tax year

#### Scenario: A final tax year

- **Given** the rules of a tax year that holds final figures only
- **When** I open Net pay
- **Then** the page does not mark the estimate as provisional

### Requirement: The estimate follows the gross salary

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#gross-salary-and-payslip, .devbook/domain/finance/domain.pay-estimate.md#pay-scenario]
```

The system SHALL estimate the net pay per month from the gross salary per month the person gives.

#### Scenario: A higher gross salary

- **Given** an estimate for a gross salary
- **When** I type a higher gross salary
- **Then** the net pay per month follows the new salary

### Requirement: The payslip of today stands beside the estimate

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#gross-salary-and-payslip, .devbook/domain/finance/domain.md#net-income]
```

The system SHALL show on Net pay the gross salary and the net income of the person's payslip today.

#### Scenario: A payslip on record

- **Given** a gross salary and a net income on record for this month
- **When** I open Net pay
- **Then** the page shows both as the payslip of today

### Requirement: The person picks a lease car or none

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#lease-car-choice, .devbook/domain/finance/domain.pay-estimate.md#drive-type]
```

The system SHALL let the person choose between no lease car, an electric lease car, and a fuel or hybrid lease car.

#### Scenario: The three choices

- **Given** the Net pay page
- **When** I look at the lease car choice
- **Then** it offers the three options No car, Electric and Fuel / hybrid

### Requirement: A lease car has its facts

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#lease-car-choice, .devbook/domain/finance/domain.pay-estimate.md#lease-car]
```

The system SHALL ask for a chosen lease car its catalogue value, its month of first admission, and the own contribution per month.

#### Scenario: An electric car is chosen

- **Given** the choice Electric
- **When** I look at the lease car
- **Then** I can give its catalogue value, its month of first admission and my own contribution

### Requirement: No car means no bijtelling

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#net-pay-with-and-without-the-car, .devbook/domain/finance/domain.md#bijtelling]
```

The system SHALL show no bijtelling and the same net pay with and without the car while no lease car is chosen.

#### Scenario: No car is chosen

- **Given** the choice No car
- **When** I look at the estimate
- **Then** the bijtelling and the net cost of the car are zero
- **And** the net pay with the car equals the net pay without it

### Requirement: The estimate follows the lease car

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#net-pay-with-and-without-the-car, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-the-net-cost-of-the-car-is-the-extra-tax-plus-the-own-contribution]
```

The system SHALL show the net pay per month without the car and with the car, and what the car costs net per month.

#### Scenario: A lease car is picked

Proved by: scenarios.md#the-lease-car-is-picked

### Requirement: An electric car takes the reduced rate up to the cap

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#bijtelling-rules-of-the-tax-year, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-an-electric-car-takes-the-reduced-rate-up-to-the-cap, .devbook/domain/finance/tax-years.md]
```

The system SHALL work out the bijtelling of an electric car at the reduced rate up to the cap and the general rate above it, as the tax year gives them for the car's year of first admission.

#### Scenario: A catalogue value above the cap

Proved by: scenarios.md#the-rate-above-the-cap-shows

#### Scenario: A catalogue value up to the cap

- **Given** an electric car whose catalogue value is not above the cap
- **When** I look at the breakdown
- **Then** the bijtelling is the whole catalogue value at the reduced rate

#### Scenario: An earlier year of first admission

- **Given** an electric car first admitted in an earlier year that has its own reduced rate
- **When** I look at the breakdown
- **Then** the bijtelling uses the reduced rate and the cap of that year of first admission

### Requirement: A fuel or hybrid car takes the general rate

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#bijtelling-rules-of-the-tax-year, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-a-fuel-or-hybrid-car-takes-the-general-rate, .devbook/domain/finance/tax-years.md]
```

The system SHALL work out the bijtelling of a fuel or hybrid car at the general rate the tax year gives for the car's first admission, over the whole catalogue value.

#### Scenario: A fuel car at the same value

Proved by: scenarios.md#a-fuel-car-is-compared-at-the-same-value

### Requirement: The reduced rate ends after its term

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#bijtelling-rules-of-the-tax-year, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-the-rate-of-first-admission-holds-for-a-fixed-term, .devbook/domain/finance/tax-years.md]
```

The system SHALL apply to a car that is past the term its first-admission rate holds for the rate the tax year gives for such a car.

#### Scenario: An electric car past its term

- **Given** an electric car whose first-admission term ended before the tax year
- **When** I look at the breakdown
- **Then** the bijtelling uses the rate the tax year gives for a car past that term

### Requirement: The own contribution comes off the bijtelling

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#lease-car-choice, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-the-own-contribution-lowers-the-bijtelling-and-not-the-tax, .devbook/domain/finance/tax-years.md]
```

The system SHALL take the own contribution off the bijtelling before tax, and off the net pay.

#### Scenario: A car with an own contribution

- **Given** a lease car with an own contribution per month
- **When** I look at the breakdown
- **Then** the taxable bijtelling is lower by the own contribution
- **And** the net cost of the car includes the own contribution

#### Scenario: An own contribution above the bijtelling

- **Given** a lease car whose own contribution of a year is above its bijtelling
- **When** I look at the breakdown
- **Then** the taxable bijtelling is zero

### Requirement: The extra tax follows the brackets and the tax credits

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#breakdown-per-month, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-the-extra-tax-of-a-car-is-the-difference-between-two-estimates, .devbook/domain/finance/tax-years.md]
```

The system SHALL work out the extra tax from the bijtelling as the tax of the year with the car less the tax without it, through the brackets and tax credits of the tax year.

#### Scenario: A bijtelling that crosses a bracket

- **Given** a taxable wage just below the start of a higher box 1 bracket
- **And** a lease car
- **When** I look at the breakdown
- **Then** the extra tax takes the part above that start at the higher rate

#### Scenario: A tax credit that is phased out

- **Given** a taxable wage in the range where the labour tax credit is phased out
- **And** a lease car
- **When** I look at the breakdown
- **Then** the extra tax includes the part of the tax credit that the bijtelling takes away

### Requirement: The breakdown shows how the estimate is built

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#breakdown-per-month, .devbook/domain/finance/domain.pay-estimate.md#pay-estimate]
```

The system SHALL show per month the gross salary, the bijtelling with the rates behind it, the own contribution, the marginal rate, the extra tax from the bijtelling, and the net cost of the car.

#### Scenario: An electric car above the cap

- **Given** an electric car with a catalogue value above the cap
- **When** I look at the breakdown
- **Then** it lists the six figures
- **And** the bijtelling names both rates

### Requirement: The page shows the year

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#year-figures-and-holiday-pay, .devbook/domain/finance/domain.month-figures.md#extra-income, .devbook/domain/finance/tax-years.md]
```

The system SHALL show per year the gross salary including holiday pay, the holiday pay with the month it is paid, and the taxable wage including the bijtelling.

#### Scenario: A year with a lease car

- **Given** a gross salary and a lease car
- **When** I look at the year figures
- **Then** the page shows the gross salary with holiday pay, the holiday pay and its month
- **And** it shows the taxable wage with the bijtelling in it

### Requirement: The bijtelling rules of the tax year are listed

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#bijtelling-rules-of-the-tax-year, .devbook/domain/finance/domain.tax-year.md#bijtelling-rule, .devbook/domain/finance/tax-years.md]
```

The system SHALL list on Net pay the bijtelling rules of the tax year, each with the cars it holds for and its percentage.

#### Scenario: The rules table

- **Given** the rules of the tax year
- **When** I look at the bijtelling rules
- **Then** the table lists the reduced rate with its cap and the general rate

### Requirement: The page says it is an estimate

```meta
type: requirement
related: [.devbook/domain/finance/features.net-pay.md#estimate-and-its-limits, .devbook/domain/finance/domain.pay-estimate.md#pay-estimate]
```

The system SHALL say on Net pay that its figures are an estimate, and point the person to their payslip.

#### Scenario: Reading the estimate

- **Given** an estimate on Net pay
- **When** I read the note under the bijtelling rules
- **Then** it says the figures are an estimate and tells me to check my payslip
