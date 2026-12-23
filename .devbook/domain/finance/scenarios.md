# Scenarios

```meta
type: scenarios
```

The end-to-end journeys of the finance context. Each part is the outcome the person reaches,
and a requirement's happy path points at the part that proves it.

## Close the month

```meta
type: scenario
related: [.devbook/domain/finance/features.months.md#months, .devbook/domain/budgeting/features.budget.md#budget, .devbook/domain/finance/features.subscriptions.md#subscriptions, .devbook/domain/finance/features.savings-goals.md#savings-goals]
actor: context.md#user
```

The person reviews an open month, deals with what still needs attention, and closes it so
that its figures stay as they were. The person then updates the budget where the month lay
away from it.

### The overview shows the key figures

- **Given** months are on record and one month is open
- **When** I open Finance
- **Then** the overview shows the net income per month, the fixed costs per month and the financial room per month
- **And** it shows the room for the whole year

### The financial room is compared with the year before

- **When** I open Income & expenses
- **Then** the year view lists the per-month figures of every year side by side
- **And** the financial room of this year stands beside that of the year before

### The subscriptions that need action are found

- **Given** an active subscription that is out of contract
- **When** I open Subscriptions
- **Then** the page shows how many subscriptions need action
- **And** the list shows that subscription with the status Out of contract

### The savings goals are at hand for the financial room

- **When** I open Savings goals
- **Then** the page shows the financial room per month beside the amount assigned to goals
- **And** each goal shows its status

### The month is closed

- **When** I choose to close the month on the overview
- **Then** a confirmation shows the month's net income, fixed costs, living budget with invest transfer, and financial room
- **When** I confirm
- **Then** the month table in Income & expenses lists the month as Closed

### The budget is adjusted on the differences

- **Given** the month I just closed spent more in one cost category than its budget amount
- **When** I read the differences Finance shows on closing
- **Then** that category shows its budget amount, its fixed cost, and the difference
- **And** Finance offers to update its monthly amount
- **When** I update the monthly amount of that category
- **Then** the budget of the year holds the new monthly amount for it

## A month with holiday pay

```meta
type: scenario
related: [.devbook/domain/finance/features.months.md#months]
actor: context.md#user
```

The person sees why one month leaves far more financial room than the others: holiday pay
counts in it as extra income.

### The room chart shows the month standing out

- **Given** a year with a transaction of holiday pay that counts in one month
- **When** I open the overview
- **Then** the room chart shows that month above the months around it
- **And** a note under the chart names the holiday pay and its month

### The month table shows the holiday pay as extra income

- **When** I open the months of the year in Income & expenses
- **Then** that month's row shows the holiday pay as extra income
- **And** that month's financial room includes the holiday pay

## Nothing imported yet

```meta
type: scenario
related: [.devbook/domain/finance/features.months.md#months]
actor: context.md#user
```

The person starts Finance for the first time and finds one way in: importing what they
already keep.

### The overview offers the first import

- **Given** nothing is imported
- **When** I open Finance
- **Then** the overview says that there are no months yet
- **And** it offers the Monthly.xlsx import and the bank import
- **And** it shows no figures

## A price refresh fails

```meta
type: scenario
related: [.devbook/domain/finance/features.crypto.md#crypto]
actor: context.md#user
```

The person asks for current crypto prices while the price service is down, and finds every
value as they left it.

### The failed refresh is named and nothing changed

- **Given** crypto holdings whose values I entered earlier
- **And** the price service does not answer
- **When** I choose Refresh prices on Crypto
- **Then** an error says the prices could not be refreshed
- **And** it says the price service did not answer
- **And** it names the day of my last entry
- **And** it says nothing was changed
- **And** every holding shows the value it had before

## Decide on a lease EV

```meta
type: scenario
related: [.devbook/domain/finance/features.net-pay.md#net-pay, .devbook/domain/finance/features.energy.md#energy]
actor: context.md#user
```

The person weighs an electric lease car: what it costs in net pay, how a fuel car compares,
and what charging at home comes to.

### The lease car is picked

- **Given** a gross salary per month on Net pay
- **When** I pick Electric with a catalogue value and a month of first admission
- **Then** the page shows the net pay per month without the car and with it
- **And** it shows what the car costs net per month

### A fuel car is compared at the same value

- **When** I pick Fuel / hybrid with the same catalogue value
- **Then** the breakdown shows the bijtelling at the general rate over the whole catalogue value
- **And** the page shows the net pay per month with this car

### The rate above the cap shows

- **When** I pick Electric with a catalogue value above the cap
- **Then** the breakdown shows the bijtelling at the reduced rate up to the cap
- **And** it shows the general rate over the rest

### Charging at home is set against the reimbursement

- **When** I open Energy & EV
- **Then** the page shows what charging the lease car at home adds to the energy bill per month
- **And** it shows what the employer reimburses
- **And** it shows the net result per month

## Use the jaarruimte before year end

```meta
type: scenario
related: [.devbook/domain/finance/features.pension.md#pension, .devbook/domain/finance/features.overview.md#overview]
actor: context.md#user
```

The person sees that the year's room for a tax-deductible pension deposit runs out at the end
of the year, and reads what a deposit would bring.

### The overview lists the deposit deadline

- **Given** an annuity room with room left for this year
- **When** I open the overview
- **Then** Coming up lists the last day to deposit for this year
- **And** it shows the planned deposit

### Pension shows the room left and the expected refund

- **When** I open Pension
- **Then** the page shows the annuity room left for this year
- **And** it shows the planned deposit with the estimated tax refund
- **And** it shows the last day a deposit counts for this year
