# Subscriptions

```meta
type: requirements
```

## Subscriptions

```meta
type: requirements
related: [.devbook/domain/finance/features.subscriptions.md#subscriptions]
```

> What the [Subscriptions](features.subscriptions.md#subscriptions) feature promises. The
> words are those of [Subscription](domain.subscription.md#subscription), and the sums behind
> the figures are invariants of
> [Subscription Summary](domain.subscription-summary.invariants.md#subscription-summary).

### Requirement: The list shows the facts of each subscription

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#subscription-list, .devbook/domain/finance/domain.subscription.md#subscription]
```

The system SHALL list each subscription with its name, type, paid-from account, per-month amount, change since the first year on record, contract end, status, and provider link.

#### Scenario: An active subscription

- **Given** an active subscription paid from one of my accounts
- **When** I open Subscriptions
- **Then** its row shows its name, type, paid-from account, per-month amount, change, contract end, status and provider link

### Requirement: A later subscription is shown as new

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#subscription-list, .devbook/domain/finance/domain.md#first-year-on-record]
```

The system SHALL show a subscription that started after the first year on record as new with its first year, in place of a change.

#### Scenario: A subscription that started later

- **Given** a subscription whose first yearly price is of a year after the first year on record
- **When** I open Subscriptions
- **Then** its row shows new with that year where other rows show a change

### Requirement: The contract end column follows the contract term

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#subscription-list, .devbook/domain/finance/domain.subscription.md#contract-term]
```

The system SHALL show as contract end the end date of a subscription that has one, its renewal when it has no end date, and when it stopped once it is cancelled.

#### Scenario: A term with an end date

- **Given** an active subscription with an end date
- **When** I open Subscriptions
- **Then** its contract end shows that date

#### Scenario: A term without an end date

- **Given** an active subscription with a yearly renewal and no end date
- **When** I open Subscriptions
- **Then** its contract end shows Yearly

#### Scenario: A cancelled subscription

- **Given** a cancelled subscription
- **When** I pick the filter Cancelled
- **Then** its contract end shows when it stopped

### Requirement: A row links to the provider

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#subscription-list]
```

The system SHALL link each subscription that holds a provider link to the provider's own site.

#### Scenario: From a row to the provider

- **Given** a subscription with a provider link
- **When** I follow the link in its row
- **Then** the provider's own site opens

### Requirement: The list filters by type

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#filter-by-type, .devbook/domain/finance/domain.subscription.md#subscription-type]
```

The system SHALL narrow the list to the active subscriptions of one type when the person picks Insurance, Utilities, Digital, or Memberships.

#### Scenario: One type is picked

- **Given** active subscriptions of the types Insurance and Digital
- **When** I pick the filter Insurance
- **Then** the list shows only the insurance subscriptions

#### Scenario: A cancelled subscription of the picked type

- **Given** a cancelled subscription of the type Insurance
- **When** I pick the filter Insurance
- **Then** the list leaves that subscription out

### Requirement: Cancelled subscriptions have their own filter

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#filter-by-type, .devbook/domain/finance/domain.subscription.md#subscription-state]
```

The system SHALL list only the cancelled subscriptions when the person picks Cancelled.

#### Scenario: The filter Cancelled

- **Given** active subscriptions and one cancelled subscription
- **When** I pick the filter Cancelled
- **Then** the list shows only the cancelled subscription

### Requirement: The filter All lists every subscription

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#filter-by-type]
```

The system SHALL list every subscription under All, the cancelled ones included.

#### Scenario: Active and cancelled together

- **Given** active subscriptions and one cancelled subscription
- **When** I open Subscriptions
- **Then** the list shows the active subscriptions and the cancelled one

### Requirement: The page counts the subscriptions

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#subscription-totals, .devbook/domain/finance/domain.subscription-summary.md#subscription-summary]
```

The system SHALL show the number of active subscriptions and the number of cancelled ones.

#### Scenario: Active and cancelled counts

- **Given** three active subscriptions and one cancelled subscription
- **When** I open Subscriptions
- **Then** the page shows three active and one cancelled

### Requirement: The page totals the active subscriptions

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#subscription-totals, .devbook/domain/finance/domain.subscription-summary.invariants.md#invariant-the-per-month-total-is-the-sum-of-the-active-subscriptions]
```

The system SHALL show the per-month total of the active subscriptions and their total per year.

#### Scenario: A cancelled subscription is left out of the total

- **Given** two active subscriptions and one cancelled subscription
- **When** I open Subscriptions
- **Then** the per-month total is the sum of the two active per-month amounts

### Requirement: The page counts what needs action

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#needs-action, .devbook/domain/finance/domain.md#needs-action]
```

The system SHALL show how many active subscriptions need action, counting each one that is out of contract or whose price jumped.

#### Scenario: A subscription is out of contract

Proved by: scenarios.md#the-subscriptions-that-need-action-are-found

#### Scenario: A price jumped

- **Given** an active subscription with the status Price jump
- **When** I open Subscriptions
- **Then** the needs-action count includes that subscription

#### Scenario: Nothing needs action

- **Given** active subscriptions that are neither out of contract nor show a price jump
- **When** I open Subscriptions
- **Then** the needs-action count is zero

### Requirement: A rise above the rise threshold shows as a price jump

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#needs-action, .devbook/domain/finance/context.md#rise-threshold, .devbook/domain/finance/domain.subscription.invariants.md#invariant-a-price-jump-is-a-rise-above-the-rise-threshold]
```

The system SHALL show an active subscription with the status Price jump when its per-month amount rose on the year before by more than the person's rise threshold.

#### Scenario: A rise above the threshold

- **Given** an active subscription whose per-month amount rose by more than the rise threshold on the year before
- **When** I open Subscriptions
- **Then** the list shows that subscription with the status Price jump

#### Scenario: A rise up to the threshold

- **Given** an active subscription whose per-month amount rose by exactly the rise threshold on the year before
- **When** I open Subscriptions
- **Then** the list does not show that subscription with the status Price jump

### Requirement: The checklist carries the subscriptions that need action

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#needs-action, .devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist]
```

The system SHALL list on the Monthly checklist a step that names how many subscriptions need action and links to Subscriptions, while at least one does.

#### Scenario: One subscription needs action

- **Given** an open month and one subscription that needs action
- **When** I open the Monthly page
- **Then** the checklist lists a to-do step for one subscription after the four money steps

#### Scenario: From the step to the list

- **Given** the checklist step for the subscriptions that need action
- **When** I follow its link
- **Then** Subscriptions opens

### Requirement: A fixed term ahead shows as in contract

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#contract-end-and-status, .devbook/domain/finance/domain.subscription.md#subscription-status]
```

The system SHALL show an active subscription as In contract while its end date lies ahead and it has no renewal.

#### Scenario: The end date lies ahead

- **Given** an active consumer subscription with an end date ahead and no renewal
- **When** I open Subscriptions
- **Then** its row shows the status In contract

### Requirement: A yearly renewal ahead shows as renewing

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#contract-end-and-status, .devbook/domain/finance/domain.subscription.md#subscription-status]
```

The system SHALL show an active subscription as Renews yearly while its end date lies ahead and its renewal is Yearly.

#### Scenario: An insurance that renews each year

- **Given** an active insurance with an end date ahead and a yearly renewal
- **When** I open Subscriptions
- **Then** its row shows the status Renews yearly

### Requirement: An energy contract past its end date is out of contract

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#contract-end-and-status, .devbook/domain/finance/domain.subscription.md#contract-kind, .devbook/domain/finance/tax-years.md]
```

The system SHALL show an active energy contract as Out of contract once its end date has passed.

#### Scenario: An energy contract past its end date

- **Given** an active energy contract whose end date has passed
- **When** I open Subscriptions
- **Then** its row shows the status Out of contract

### Requirement: A consumer subscription past its end date is monthly cancellable

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#contract-end-and-status, .devbook/domain/finance/domain.subscription.md#contract-kind, .devbook/domain/finance/tax-years.md]
```

The system SHALL show an active consumer subscription as Monthly cancellable once its end date has passed.

#### Scenario: A consumer subscription past its end date

- **Given** an active consumer subscription whose end date has passed
- **When** I open Subscriptions
- **Then** its row shows the status Monthly cancellable

### Requirement: The timeline shows the end dates

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#contract-end-and-status, .devbook/domain/finance/domain.subscription-summary.md#subscription-summary]
```

The system SHALL show on a timeline the end date of every active subscription that has one, in time order, with today marked.

#### Scenario: End dates before and after today

- **Given** one active subscription whose end date has passed and one whose end date lies ahead
- **When** I open Subscriptions
- **Then** the timeline shows the first before today and the second after it

#### Scenario: A subscription without an end date

- **Given** an active subscription with a monthly renewal and no end date
- **When** I open Subscriptions
- **Then** the timeline leaves that subscription out

### Requirement: The page shows the cashback

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#cashback, .devbook/domain/finance/domain.md#cashback]
```

The system SHALL show the cashback per month and the number of subscriptions that earn it.

#### Scenario: Two subscriptions on a cashback card

- **Given** two active subscriptions paid from a card that pays cashback
- **When** I open Subscriptions
- **Then** the page shows the cashback per month on two subscriptions

### Requirement: A new subscription starts as a draft row

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#add-a-subscription, .devbook/domain/finance/domain.subscription.md#subscription-state]
```

The system SHALL add a draft row at the top of the list when the person chooses Add subscription, with name, type, paid-from account, per-month amount, and contract end to fill in.

#### Scenario: The person adds a subscription

- **Given** the list of subscriptions
- **When** I choose Add subscription
- **Then** a new row with the status Draft stands at the top of the list

### Requirement: The paid-from choice lists the accounts

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#add-a-subscription, .devbook/domain/finance/domain.account.md#account]
```

The system SHALL offer the person's accounts as the choices for the paid-from account of a subscription.

#### Scenario: Picking the paid-from account

- **Given** two accounts and a draft subscription
- **When** I open the paid-from choice of the draft
- **Then** it offers both accounts

### Requirement: A subscription names its counterparty and cost category

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#subscriptions, .devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-a-payment-is-found-by-counterparty-and-cost-category-within-the-month]
```

The system SHALL let the person record for a subscription the counterparty that is paid and the cost category its payment counts in.

#### Scenario: Counterparty and category are recorded

- **Given** a subscription without a counterparty and a cost category
- **When** I record its counterparty and pick its cost category
- **Then** the subscription holds both

### Requirement: The price of a subscription is kept with its start day

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#subscription-list, .devbook/domain/finance/domain.subscription.md#dated-price, .devbook/domain/finance/domain.subscription.invariants.md#invariant-a-subscription-holds-one-dated-price-per-day]
```

The system SHALL keep each price of a subscription with the day from which its per-month amount holds.

#### Scenario: A new price that lies ahead

- **Given** an active subscription with a per-month amount
- **When** I record a new per-month amount from a day that lies ahead
- **Then** the list shows the present per-month amount until that day

### Requirement: The contract kind follows from the type

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#contract-end-and-status, .devbook/domain/finance/domain.subscription.md#contract-kind, .devbook/domain/finance/domain.subscription.invariants.md#invariant-the-contract-kind-follows-from-the-subscription-type]
```

The system SHALL derive the contract kind of a subscription from its subscription type, and ask the person for none.

#### Scenario: Adding a subscription

- **Given** the list of subscriptions
- **When** I add a subscription and pick its type
- **Then** the row asks for no contract kind

### Requirement: A health insurance shows its switch window

```meta
type: requirement
related: [.devbook/domain/finance/features.subscriptions.md#contract-end-and-status, .devbook/domain/finance/domain.subscription.invariants.md#invariant-the-switch-window-opens-when-the-next-premium-is-due, .devbook/domain/finance/domain.subscription.invariants.md#invariant-a-health-insurance-ends-on-the-cancelling-deadline-of-its-year, .devbook/domain/finance/tax-years.md]
```

The system SHALL show an active health insurance as Switch window open from the day the next premium must be announced until the last day for cancelling.

#### Scenario: Inside the switch window

- **Given** an active health insurance and a day inside the switch window of the year
- **When** I open Subscriptions on that day
- **Then** its row shows the status Switch window open

#### Scenario: Before the switch window

- **Given** an active health insurance and a day before the next premium must be announced
- **When** I open Subscriptions on that day
- **Then** its row does not show the status Switch window open

#### Scenario: The end date of a health insurance

- **Given** an active health insurance
- **When** I open Subscriptions
- **Then** its contract end shows the last day for cancelling of the year
