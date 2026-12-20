# Transactions

```meta
type: requirements
```

## Transactions

```meta
type: requirements
related: [.devbook/domain/finance/features.transactions.md#transactions]
```

> What the [Transactions](features.transactions.md#transactions) feature promises. The rules
> behind an import are invariants of
> [Transaction Import](domain.transaction-import.invariants.md#transaction-import), and the
> sums behind the fixed costs are invariants of
> [Month Figures](domain.month-figures.invariants.md#month-figures).

### Requirement: A bank import records each line as a transaction

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#bank-import, .devbook/domain/finance/domain.transaction.md#transaction]
```

The system SHALL record each new line of a bank CSV file the person imports as a transaction with its account, booking date, amount, counterparty, description, and reference.

#### Scenario: A file with new lines

- **Given** a bank CSV file whose lines are not on record
- **When** I import the file
- **Then** each line is on record as a transaction with those six facts

### Requirement: A duplicate line is skipped

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#bank-import, .devbook/domain/finance/domain.transaction-import.invariants.md#invariant-a-duplicate-line-records-no-transaction, .devbook/domain/finance/domain.md#duplicate]
```

The system SHALL skip a line of a bank CSV file whose account, booking date, amount, and description or reference equal those of a transaction on record.

#### Scenario: The same file twice

- **Given** a bank CSV file I imported before
- **When** I import the file again
- **Then** no transaction is added

#### Scenario: Two files that overlap

- **Given** two bank CSV files that share some lines
- **When** I import the second file after the first
- **Then** each shared line is on record once

### Requirement: The import says how many lines it skipped

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#bank-import, .devbook/domain/finance/domain.transaction-import.md#import-result]
```

The system SHALL show after a bank import how many lines it skipped as duplicates.

#### Scenario: An import with duplicates

- **Given** a bank CSV file of which some lines are on record already
- **When** I import the file
- **Then** the import result names the number of lines it skipped as duplicates

### Requirement: A rule categorises an imported line

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#categorisation-rules, .devbook/domain/finance/domain.cost-category.md#categorisation-rule, .devbook/domain/finance/domain.transaction-import.invariants.md#invariant-a-matching-rule-gives-the-transaction-its-category]
```

The system SHALL give an imported transaction the cost category of the person's categorisation rule that matches its counterparty or its description.

#### Scenario: A rule on the counterparty

- **Given** a categorisation rule that ties a counterparty to a cost category
- **When** I import a bank CSV file with a line of that counterparty
- **Then** the transaction of that line holds that cost category

#### Scenario: A rule on the description

- **Given** a categorisation rule that ties a description to a cost category
- **When** I import a bank CSV file with a line of that description
- **Then** the transaction of that line holds that cost category

### Requirement: An unmatched line waits for the person

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#manual-pick, .devbook/domain/finance/domain.md#uncategorised, .devbook/domain/finance/domain.transaction-import.invariants.md#invariant-a-transaction-no-rule-matches-is-recorded-uncategorised]
```

The system SHALL leave an imported transaction that no categorisation rule matches uncategorised until the person picks a cost category for it.

#### Scenario: No rule matches

- **Given** no categorisation rule that matches a line of a bank CSV file
- **When** I import the file
- **Then** the transaction of that line is uncategorised

#### Scenario: The person picks a category

- **Given** an uncategorised transaction
- **When** I pick a cost category for it
- **Then** the transaction holds that cost category

### Requirement: A pick can be saved as a rule

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#manual-pick, .devbook/domain/finance/domain.cost-category.md#categorisation-rule]
```

The system SHALL offer to save the cost category the person picks for a transaction as a categorisation rule.

#### Scenario: A pick becomes a rule

- **Given** an uncategorised transaction
- **When** I pick a cost category for it and save the pick as a rule
- **Then** that cost category holds a rule made from this transaction

#### Scenario: A pick without a rule

- **Given** an uncategorised transaction
- **When** I pick a cost category for it and save no rule
- **Then** my categorisation rules are as they were

### Requirement: The cost categories start from the workbook

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#cost-categories, .devbook/domain/finance/features.months.md#first-import, .devbook/domain/finance/domain.cost-category.invariants.md#invariant-the-list-starts-from-the-categories-of-the-workbook]
```

The system SHALL start the list of cost categories with the categories of the Monthly.xlsx workbook the person imports.

#### Scenario: After the first import

- **Given** nothing is imported
- **When** I import my Monthly.xlsx workbook
- **Then** the list of cost categories holds the categories of the workbook

### Requirement: The person adds and renames cost categories

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#cost-categories, .devbook/domain/finance/domain.cost-category.invariants.md#invariant-a-renamed-category-keeps-what-names-it]
```

The system SHALL let the person add a cost category and rename an existing one.

#### Scenario: A category is added

- **Given** my list of cost categories
- **When** I add a cost category
- **Then** I can pick it for a transaction

#### Scenario: A category is renamed

- **Given** a cost category that months and transactions hold
- **When** I rename it
- **Then** those months and transactions show the new name

### Requirement: A retired cost category stays on history

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#cost-categories, .devbook/domain/finance/domain.cost-category.invariants.md#invariant-a-retired-category-stays-on-history]
```

The system SHALL let the person retire a cost category, and keep it on the months and transactions that hold it.

#### Scenario: A category with history is retired

- **Given** a cost category that closed months and transactions hold
- **When** I retire it
- **Then** those months and transactions still show it

### Requirement: Transactions make up the fixed cost of their category

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#fixed-costs-per-category, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-a-categorised-transaction-counts-in-the-fixed-cost-of-its-category]
```

The system SHALL count each categorised transaction of a month in that month's fixed cost of its cost category.

#### Scenario: Two transactions in one category

- **Given** an open month with two transactions in one cost category
- **When** I read the month's fixed costs
- **Then** the fixed cost of that category includes both amounts

#### Scenario: An uncategorised transaction

- **Given** an open month with an uncategorised transaction
- **When** I read the month's fixed costs
- **Then** no cost category includes its amount

### Requirement: Subscriptions and loans feed the fixed costs

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#fixed-costs-per-category, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-an-active-subscription-feeds-the-fixed-costs-of-the-month, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-a-running-loan-feeds-the-fixed-costs-of-the-month]
```

The system SHALL count the per-month amount of each active subscription and the monthly payment of each running loan in the month's fixed costs per category.

#### Scenario: An active subscription

- **Given** an open month and an active subscription that no transaction of the month books
- **When** I read the month's fixed costs
- **Then** they include the per-month amount of that subscription

#### Scenario: A running loan

- **Given** an open month and a running loan that no transaction of the month books
- **When** I read the month's fixed costs
- **Then** they include the monthly payment of that loan

#### Scenario: A cancelled subscription

- **Given** an open month and a cancelled subscription
- **When** I read the month's fixed costs
- **Then** they include nothing for that subscription

### Requirement: A payment counts once

```meta
type: requirement
related: [.devbook/domain/finance/features.transactions.md#fixed-costs-per-category, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-a-payment-counts-once-in-a-month]
```

The system SHALL count a subscription amount or a loan payment once in a month's fixed costs when a transaction of that month already books it.

#### Scenario: A subscription the bank already booked

- **Given** an active subscription and a transaction of the open month that books its payment
- **When** I read the month's fixed costs
- **Then** they count that payment once
