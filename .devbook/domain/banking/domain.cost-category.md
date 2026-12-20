# Cost Category

```meta
type: domain
```

## Cost Category

```meta
type: aggregate
aliases: [CostCategory, Category]
related: [.devbook/domain/banking/domain.cost-category.invariants.md#cost-category, .devbook/domain/banking/features.transactions.md#cost-categories, .devbook/domain/banking/features.transactions.md#categorisation-rules, .devbook/domain/banking/features.transactions.md#category-roles, .devbook/domain/banking/domain.transaction.md#transaction]
```

```mermaid
stateDiagram-v2
    [*] --> Active: add
    Active --> Active: rename
    Active --> Retired: retire
    Retired --> Active: restore
```

One group the person files bank lines under. Most categories hold a cost. A category can
also hold money that comes in, such as holiday pay or a tax refund.

The list of cost categories is the person's own. It starts with the categories of the
Monthly.xlsx workbook, and it starts empty when no workbook is imported. The person adds,
renames, retires, and restores categories.

- **Why an aggregate:** a category has an identity and a life of its own. Transactions and
  rules name it by id, and so does Finance. A new name reaches all of them, and a retired
  category stays on what already holds it.
- **Why it owns its rules:** a rule leads to exactly one category, so the rule cannot
  outlive the category or point at none.

| Fact | Recorded or derived |
|---|---|
| Name | Recorded. The person can change it. |
| [Category State](#category-state) | Recorded. |
| [Category Role](#category-role) | Recorded, one or none. |
| [Categorisation Rules](#categorisation-rule) | Recorded, none or more. |

A [transaction](domain.transaction.md#transaction) names a cost category by its id only. The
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
| Active | The person files bank lines under the category. |
| Retired | The person stopped using the category. It stays on the transactions that hold it, and the person can restore it. |

### Category Role

```meta
type: enum
aliases: [CategoryRole, Role]
related: [.devbook/domain/finance/domain.energy-summary.md#energy-summary, .devbook/domain/finance/domain.annuity-deduction.md#annuity-deduction, .devbook/domain/finance/domain.month-figures.md#month-figures]
```

A special meaning a category has for a figure outside Banking. The name of a category is
the person's own and can change, so the role says what the name cannot. The list is fixed:
the person gives a role to a category, and adds no role.

| Value | Meaning | Read by |
|---|---|---|
| Energy & water | The category holds what the home pays for energy and water. | [Energy Summary](../finance/domain.energy-summary.md#energy-summary) |
| Pension deposit | A transaction in the category is a deposit into a pension annuity. | [Annuity Deduction](../finance/domain.annuity-deduction.md#annuity-deduction) |
| Invest transfer | A transaction in the category moves money to the investments. | [Month Figures](../finance/domain.month-figures.md#month-figures) |
