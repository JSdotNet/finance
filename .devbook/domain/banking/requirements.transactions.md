# Transactions

```meta
type: requirements
```

## Transactions

```meta
type: requirements
related: [.devbook/domain/banking/features.transactions.md#transactions]
```

> What the [Transactions](features.transactions.md#transactions) feature promises. The rules
> behind an import are invariants of
> [Transaction Import](domain.transaction-import.invariants.md#transaction-import), and the
> rules of a category are invariants of
> [Cost Category](domain.cost-category.invariants.md#cost-category). What Finance does with
> the transactions is promised under [Months](../finance/requirements.months.md#months) and
> [Budget](../finance/requirements.budget.md#budget).

### Requirement: Banking reads bunq and RegioBank

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#bank-connections, .devbook/domain/banking/domain.bank-connection.md#bank, .devbook/domain/banking/domain.bank-connection.invariants.md#invariant-the-bank-fixes-the-channel]
```

The system SHALL bring in the bank lines of bunq through its API and those of RegioBank from a CSV file the person picks.

#### Scenario: A CSV file of RegioBank

- **Given** a bank connection to RegioBank
- **When** I pick a CSV file I exported at RegioBank
- **Then** the lines of that file are imported

#### Scenario: The API of bunq

- **Given** a bank connection to bunq
- **When** an import runs for that connection
- **Then** the lines bunq gives through its API are imported

### Requirement: An import brings the bank accounts

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#bank-connections, .devbook/domain/banking/domain.bank-account.md#bank-account, .devbook/domain/banking/domain.bank-account.invariants.md#invariant-the-balance-is-the-one-the-latest-import-reported]
```

The system SHALL keep each bank account an import brings on record, with the balance the bank reported with the latest import.

#### Scenario: A bank account seen for the first time

- **Given** a bank connection with no bank account on record
- **When** an import brings lines of one bank account
- **Then** that bank account is on record with the balance the bank reported

### Requirement: A bank import records each line as a transaction

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#bank-import, .devbook/domain/banking/domain.transaction.md#transaction]
```

The system SHALL record each new bank line of an import as a transaction with its bank account, booking date, amount, counterparty, description, and reference.

#### Scenario: An import with new lines

- **Given** bank lines that are not on record
- **When** I import them
- **Then** each line is on record as a transaction with those six facts

### Requirement: A duplicate line is skipped

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#bank-import, .devbook/domain/banking/domain.transaction-import.invariants.md#invariant-a-duplicate-line-records-no-transaction, .devbook/domain/banking/domain.md#duplicate]
```

The system SHALL skip a bank line whose bank account, booking date, amount, and description or reference equal those of a transaction on record.

#### Scenario: The same file twice

- **Given** a bank CSV file I imported before
- **When** I import the file again
- **Then** no transaction is added

#### Scenario: Two imports that overlap

- **Given** two imports that share some bank lines
- **When** the second import runs after the first
- **Then** each shared line is on record once

### Requirement: The import says how many lines it skipped

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#bank-import, .devbook/domain/banking/domain.transaction-import.md#import-result]
```

The system SHALL show after an import how many lines it skipped as duplicates.

#### Scenario: An import with duplicates

- **Given** bank lines of which some are on record already
- **When** I import them
- **Then** the import result names the number of lines it skipped as duplicates

### Requirement: A rule categorises an imported line

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#categorisation-rules, .devbook/domain/banking/domain.cost-category.md#categorisation-rule, .devbook/domain/banking/domain.transaction-import.invariants.md#invariant-a-matching-rule-gives-the-transaction-its-category, .devbook/domain/banking/domain.cost-category.invariants.md#invariant-a-rule-matches-the-text-it-contains]
```

The system SHALL give an imported transaction the cost category of the person's categorisation rule whose text its counterparty or its description contains, whatever the case of the letters.

#### Scenario: A rule on the counterparty

- **Given** a categorisation rule that ties a text in the counterparty to a cost category
- **When** I import a bank line whose counterparty contains that text
- **Then** the transaction of that line holds that cost category

#### Scenario: A rule on the description

- **Given** a categorisation rule that ties a text in the description to a cost category
- **When** I import a bank line whose description contains that text
- **Then** the transaction of that line holds that cost category

#### Scenario: The text in another case

- **Given** a categorisation rule whose text is written in lower case
- **When** I import a bank line that holds the same text in capitals
- **Then** the transaction of that line holds the cost category of the rule

### Requirement: The most specific rule wins

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#categorisation-rules, .devbook/domain/banking/domain.transaction-import.invariants.md#invariant-the-most-specific-rule-wins]
```

The system SHALL give a transaction that rules of several cost categories match the cost category of the rule with the longest text.

#### Scenario: A short and a long rule both match

- **Given** two matching rules of two cost categories, one with a longer text than the other
- **When** I import a bank line that both rules match
- **Then** the transaction holds the cost category of the rule with the longer text

### Requirement: An unmatched line waits for the person

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#manual-pick, .devbook/domain/banking/domain.md#uncategorised, .devbook/domain/banking/domain.transaction-import.invariants.md#invariant-a-transaction-no-rule-matches-is-recorded-uncategorised]
```

The system SHALL leave an imported transaction that no categorisation rule matches uncategorised until the person picks a cost category for it.

#### Scenario: No rule matches

- **Given** no categorisation rule that matches a bank line
- **When** I import that line
- **Then** the transaction of that line is uncategorised

#### Scenario: The person picks a category

- **Given** an uncategorised transaction
- **When** I pick a cost category for it
- **Then** the transaction holds that cost category

### Requirement: A pick can be saved as a rule

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#manual-pick, .devbook/domain/banking/domain.cost-category.md#categorisation-rule]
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

### Requirement: A saved rule categorises the lines that wait

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#manual-pick, .devbook/domain/banking/domain.transaction-import.invariants.md#invariant-a-saved-rule-categorises-the-transactions-that-wait]
```

The system SHALL give the cost category of a rule the person saves to every uncategorised transaction on record that the rule matches.

#### Scenario: Two lines wait for the same rule

- **Given** two uncategorised transactions of one counterparty
- **When** I save a rule that matches that counterparty
- **Then** both transactions hold the cost category of the rule

### Requirement: The category of a transaction can be changed

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#manual-pick, .devbook/domain/banking/domain.transaction.invariants.md#invariant-the-cost-category-of-a-transaction-can-be-changed]
```

The system SHALL let the person give a categorised transaction another cost category.

#### Scenario: A rule filed the line wrongly

- **Given** a transaction that a rule gave a cost category
- **When** I pick another cost category for it
- **Then** the transaction holds the cost category I picked

### Requirement: The cost categories start from the workbook

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#cost-categories, .devbook/domain/finance/features.months.md#first-import, .devbook/domain/banking/domain.cost-category.md#cost-category]
```

The system SHALL start the list of cost categories with the categories of the Monthly.xlsx workbook the person imports, and empty when the person imports none.

#### Scenario: After the first import

- **Given** nothing is imported
- **When** I import my Monthly.xlsx workbook
- **Then** the list of cost categories holds the categories of the workbook

#### Scenario: No workbook

- **Given** nothing is imported
- **When** I import bank lines and no workbook
- **Then** the list of cost categories is empty

### Requirement: The person adds and renames cost categories

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#cost-categories, .devbook/domain/banking/domain.cost-category.invariants.md#invariant-a-renamed-category-keeps-what-names-it]
```

The system SHALL let the person add a cost category and rename an existing one.

#### Scenario: A category is added

- **Given** my list of cost categories
- **When** I add a cost category
- **Then** I can pick it for a transaction

#### Scenario: A category is renamed

- **Given** a cost category that transactions hold
- **When** I rename it
- **Then** those transactions show the new name

### Requirement: A retired cost category stays on history

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#cost-categories, .devbook/domain/banking/domain.cost-category.invariants.md#invariant-a-retired-category-stays-on-history]
```

The system SHALL let the person retire a cost category, and keep it on the transactions that hold it.

#### Scenario: A category with history is retired

- **Given** a cost category that transactions hold
- **When** I retire it
- **Then** those transactions still show it

### Requirement: A retired cost category takes no new transaction

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#cost-categories, .devbook/domain/banking/domain.transaction.invariants.md#invariant-a-transaction-takes-no-retired-cost-category]
```

The system SHALL file no transaction under a retired cost category, by a rule or by a pick of the person.

#### Scenario: A rule of a retired category

- **Given** a retired cost category with a rule
- **When** I import a bank line that the rule matches
- **Then** the transaction of that line does not hold the retired category

#### Scenario: Picking a category

- **Given** a retired cost category and an uncategorised transaction
- **When** I pick a cost category for the transaction
- **Then** the retired category is not offered

### Requirement: A retired cost category can be restored

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#cost-categories, .devbook/domain/banking/domain.cost-category.invariants.md#invariant-only-a-retired-category-is-restored]
```

The system SHALL let the person restore a retired cost category, with the rules it had.

#### Scenario: A category is restored

- **Given** a retired cost category with a rule
- **When** I restore it
- **Then** I can pick it for a transaction again

### Requirement: A cost category can carry a role

```meta
type: requirement
related: [.devbook/domain/banking/features.transactions.md#category-roles, .devbook/domain/banking/domain.cost-category.md#category-role, .devbook/domain/banking/domain.cost-category.invariants.md#invariant-a-category-carries-one-role-or-none]
```

The system SHALL let the person give a cost category one role from the fixed list of category roles, and keep that role when the category is renamed.

#### Scenario: A role is given

- **Given** a cost category without a role
- **When** I give it the role Energy & water
- **Then** the category carries that role

#### Scenario: A category with a role is renamed

- **Given** a cost category with the role Energy & water
- **When** I rename the category
- **Then** it still carries the role Energy & water
