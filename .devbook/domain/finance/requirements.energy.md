# Energy

```meta
type: requirements
```

## Energy

```meta
type: requirements
related: [.devbook/domain/finance/features.energy.md#energy]
```

> What the [Energy](features.energy.md#energy) feature promises. The sums behind the figures
> are invariants of [Energy Usage](domain.energy-usage.invariants.md#energy-usage),
> [Energy Summary](domain.energy-summary.invariants.md#energy-summary), and
> [Charging Comparison](domain.charging-comparison.invariants.md#charging-comparison). The
> rules on returned electricity and on paying back charging costs belong to a year, and their
> values and sources are on [Tax Years](tax-years.md).

### Requirement: The page shows the state of the energy contract

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#energy-contract, .devbook/domain/finance/domain.energy-summary.md#energy-summary, .devbook/domain/finance/domain.subscription.md#subscription-status]
```

The system SHALL show on Energy & EV the status of the energy contract and, for a contract that is out of contract, the day its term ended.

#### Scenario: An energy contract past its end date

- **Given** an active energy contract whose end date has passed
- **When** I open Energy & EV
- **Then** the page shows the contract as expired since its end date

### Requirement: The page shows the monthly payment against its peak

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#monthly-payment, .devbook/domain/finance/domain.energy-summary.invariants.md#invariant-the-peak-is-the-year-with-the-highest-yearly-price]
```

The system SHALL show on Energy & EV the per-month amount of the energy contract, with its change against the year in which that amount was highest.

#### Scenario: A payment below its peak

- **Given** an energy contract that cost the most per month in an earlier year
- **When** I open Energy & EV
- **Then** the page shows this year's per-month amount with its change against that year
- **And** it names that year and its per-month amount

### Requirement: Energy and water are charted per year

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#monthly-payment, .devbook/domain/banking/domain.cost-category.md#category-role, .devbook/domain/finance/domain.year-summary.md#year-summary, .devbook/domain/finance/domain.energy-summary.invariants.md#invariant-one-cost-category-holds-energy-and-water]
```

The system SHALL chart on Energy & EV, for each year on record, the per-month amount of the cost category with the role Energy & water.

#### Scenario: Several years on record

- **Given** months of several years with a fixed cost in the category with the role Energy & water
- **When** I open Energy & EV
- **Then** the chart shows one per-month amount for each year

### Requirement: Usage is shown per contract year

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#usage-per-contract-year, .devbook/domain/finance/domain.energy-usage.md#energy-usage]
```

The system SHALL show for each contract year on record the electricity used and the electricity returned.

#### Scenario: Two contract years on record

- **Given** energy usage for two contract years
- **When** I open Energy & EV
- **Then** the page shows the electricity used and returned for each of the two years

### Requirement: The page shows the net electricity of the latest contract year

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#usage-per-contract-year, .devbook/domain/finance/domain.md#net-electricity, .devbook/domain/finance/domain.energy-usage.invariants.md#invariant-net-electricity-is-used-less-returned]
```

The system SHALL show on Energy & EV the net electricity of the latest contract year on record, with the electricity used and the electricity returned beside it.

#### Scenario: A home that returns electricity

- **Given** energy usage with electricity used and returned in the latest contract year
- **When** I open Energy & EV
- **Then** the page shows the electricity used less the electricity returned
- **And** it shows both figures beside it

### Requirement: The page shows the gas use against an earlier year

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#usage-per-contract-year, .devbook/domain/finance/domain.energy-summary.md#energy-summary]
```

The system SHALL show the gas use of the latest contract year on record, with the gas use of an earlier contract year and the change between the two.

#### Scenario: Gas use that fell

- **Given** gas use in the latest contract year below that of an earlier contract year
- **When** I open Energy & EV
- **Then** the page shows the latest gas use, the earlier gas use and the change

### Requirement: A gap in the readings is named

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#meter-reading-import, .devbook/domain/finance/domain.energy-summary.md#energy-summary]
```

The system SHALL name the month since which no meter readings are on record, and offer the meter reading import there, while such a gap exists.

#### Scenario: Contract years without readings

- **Given** energy usage up to a contract year that ended before today
- **When** I open Energy & EV
- **Then** the page says there are no readings since the month that year ended
- **And** it offers to import meter readings

### Requirement: Meter readings are imported from a file

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#meter-reading-import, .devbook/domain/finance/domain.energy-usage.md#energy-usage, .devbook/architecture/05-building-block-view.md#integration-seam]
```

The system SHALL let the person import a file of meter readings, which sets the energy usage of the contract years it covers.

#### Scenario: An import fills the gap

- **Given** contract years without energy usage
- **When** I import a file of meter readings that covers them
- **Then** the page shows the electricity used and returned for those contract years

### Requirement: The checklist carries an energy contract that is out of contract

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#energy-contract, .devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist, .devbook/domain/finance/domain.energy-summary.md#energy-summary]
```

The system SHALL list on the Monthly checklist, while the energy contract is out of contract, a step that names since when, shows its per-month amount, and links to Energy & EV.

#### Scenario: The step of an open month

- **Given** an open month and an energy contract that is out of contract
- **When** I open the Monthly page
- **Then** the checklist lists a step for the energy contract with the state Out of contract
- **And** the step shows the contract's per-month amount

#### Scenario: From the step to Energy & EV

- **Given** the checklist step for the energy contract
- **When** I follow its link
- **Then** Energy & EV opens

### Requirement: The ways to charge are compared per 100 km

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#charging-comparison, .devbook/domain/finance/domain.charging-profile.md#charging-way, .devbook/domain/finance/domain.charging-comparison.md#charging-comparison]
```

The system SHALL show the cost per 100 km of charging at home, at home on own solar power, at a public charger, and at a fast charger, beside that of a comparable petrol car.

#### Scenario: A charging profile on record

- **Given** a charging profile with a consumption and a price for each way of charging
- **When** I open Energy & EV
- **Then** the page shows a cost per 100 km for each of the four ways and for the petrol car

### Requirement: The comparison names what it rests on

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#charging-comparison, .devbook/domain/finance/domain.charging-profile.md#charging-profile]
```

The system SHALL name with the comparison the distance per month, the consumption per 100 km, and each price it uses, and call those prices examples.

#### Scenario: Reading the comparison

- **Given** a charging profile
- **When** I open Energy & EV
- **Then** the page names the distance, the consumption and the prices behind the comparison
- **And** it calls the prices examples

### Requirement: The person picks the distance per month

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#charging-comparison, .devbook/domain/finance/domain.charging-comparison.invariants.md#invariant-the-electricity-charged-follows-the-distance-and-the-consumption]
```

The system SHALL let the person pick a distance per month from the choices the page offers, and work the home charging figures out for that distance.

#### Scenario: A longer distance

- **Given** the comparison at one distance per month
- **When** I pick a longer distance
- **Then** the electricity charged per month rises in step with the distance

### Requirement: Home charging is set against the reimbursement

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#home-charging-and-reimbursement, .devbook/domain/finance/domain.charging-comparison.md#charging-comparison, .devbook/domain/finance/domain.md#charging-reimbursement, .devbook/domain/finance/tax-years.md]
```

The system SHALL show for a lease car charged at home, per month, the electricity charged, what it adds to the energy bill, what the employer reimburses, and the net result.

#### Scenario: A lease car charged at home

Proved by: scenarios.md#charging-at-home-is-set-against-the-reimbursement

### Requirement: The end of net metering is named

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#end-of-net-metering, .devbook/domain/finance/domain.md#net-metering, .devbook/domain/finance/domain.tax-year.md#energy-rule, .devbook/domain/finance/tax-years.md]
```

The system SHALL name with the comparison the day net metering ends, as the rules of the tax years give it, and say what that changes for charging on own solar power.

#### Scenario: Before net metering ends

- **Given** a day on which net metering still applies
- **When** I open Energy & EV
- **Then** the page names the day net metering ends
- **And** it says that charging on the own solar surplus is then worth more than returning it

### Requirement: A provisional tax year is named with the comparison

```meta
type: requirement
related: [.devbook/domain/finance/features.energy.md#end-of-net-metering, .devbook/domain/finance/domain.tax-year.md#figure-status, .devbook/domain/finance/domain.charging-comparison.invariants.md#invariant-a-comparison-of-a-provisional-tax-year-is-provisional, .devbook/domain/finance/tax-years.md]
```

The system SHALL say with the charging comparison that it is provisional while a tax year whose energy rule it uses is provisional.

#### Scenario: A provisional tax year

- **Given** a comparison that uses the energy rule of a provisional tax year
- **When** I open Energy & EV
- **Then** the comparison is marked as provisional
