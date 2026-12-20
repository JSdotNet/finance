# Cost Category

```meta
type: domain
```

## Cost Category

```meta
type: aggregate
aliases: [CostCategory, Category]
related: [.devbook/domain/finance/domain.cost-category.invariants.md#cost-category, .devbook/domain/finance/features.transactions.md#cost-categories, .devbook/domain/finance/features.transactions.md#categorisation-rules, .devbook/domain/finance/domain.month.md#fixed-cost, .devbook/domain/finance/domain.transaction.md#transaction]
```

```mermaid
stateDiagram-v2
    [*] --> Active: add
    Active --> Active: rename
    Active --> Retired: retire
```

One group the person files costs under. The list of cost categories is the person's own: it
starts with the categories of the Monthly.xlsx workbook, and the person adds, renames, and
retires categories.

- **Why an aggregate:** a category has an identity and a life of its own. Months,
  transactions, and rules name it by id, so a new name reaches all of them and a retired
  category stays on what already holds it.
- **Why it owns its rules:** a rule leads to exactly one category, so the rule cannot
  outlive the category or point at none.

| Fact | Recorded or derived |
|---|---|
| Name | Recorded. The person can change it. |
| [Category State](#category-state) | Recorded. |
| [Categorisation Rules](#categorisation-rule) | Recorded, none or more. |

A [fixed cost](domain.month.md#fixed-cost) of a month and a
[transaction](domain.transaction.md#transaction) name a cost category by its id only. The
rules are on [the invariants page](domain.cost-category.invariants.md#cost-category).

### Categorisation Rule

```meta
type: value-object
aliases: [CategorisationRule, Rule]
```

A rule of the person that files bank lines under this category. It holds the
[Match Field](#match-field) it reads and the text it looks for there. Two are equal when
field and text are equal.

[Transaction Import](domain.transaction-import.md#transaction-import) applies the rules to
each line it records.

### Match Field

```meta
type: enum
aliases: [MatchField]
```

| Value | Meaning |
|---|---|
| Counterparty | The rule reads who paid or was paid. |
| Description | The rule reads the text the bank gives with the line. |

### Category State

```meta
type: enum
aliases: [CategoryState]
```

| Value | Meaning |
|---|---|
| Active | The person files costs under the category. |
| Retired | The person stopped using the category. It stays on the months and transactions that hold it. |
