# Banking

```meta
index: root
type: context
c4: [finance.app]
related: [.devbook/domain/banking/domain.md, .devbook/domain/finance/context.md, .devbook/domain/budgeting/context.md, .devbook/architecture/05-building-block-view.md#integration-seam, .devbook/architecture/08-crosscutting-concepts.md#external-integration, .devbook/architecture/adr/0004-solution-structure.md]
demo: [.devbook/design/finance-app.demo.html#overview/import]
```

Banking keeps the record of what the person's banks booked. It brings in the lines of each
bank account and files each line under one of the person's own cost categories. It moves no
money.

**Owns**

- The [bank connections](domain.bank-connection.md#bank-connection): bunq through its API,
  and RegioBank through a CSV file the person exports.
- The [bank accounts](domain.bank-account.md#bank-account) a connection brings.
- The [transactions](domain.transaction.md#transaction), one per line a bank booked.
- The [import](domain.transaction-import.md#transaction-import), which skips a line that is
  on record already.
- The [cost categories](domain.cost-category.md#cost-category), with their categorisation
  rules and their roles.
- [Payment Match](domain.payment-match.md#payment-match), which tells which transactions of
  a month pay one counterparty.

**Outside the boundary**

| Concern | Owner |
|---|---|
| The budget | [Budgeting](../budgeting/context.md) |
| The months, and every figure built on the transactions | [Finance](../finance/context.md) |
| Subscriptions and loans, and which of them a payment belongs to | [Finance](../finance/context.md) |
| How the API of a bank is reached, and where its credentials are kept | arc42, at the [Integration Seam](../../architecture/05-building-block-view.md#integration-seam) |
| Where the code of a second bounded context lives | arc42, in [Solution Structure](../../architecture/adr/0004-solution-structure.md) |
| Paying, transferring, and trading | Nobody. Banking reads and never acts at the bank. |

**Published language**

Banking publishes its cost categories with their roles, its bank accounts with their
balance, its transactions with their category, and the answers of Payment Match. Finance
reads them through its anti-corruption layer (ACL) and changes none of them. Budgeting reads
the cost categories the same way.

**Strategic rules**

- Banking knows nothing of Finance's model or of Budgeting's. It holds no month,
  subscription, loan, or budget.
- Banking, Finance, and Budgeting share one value object,
  [Money](../finance/domain.md#money), as a shared kernel. An amount means the same in all
  three, so nothing translates it.
- Every bank enters through an ACL. The ACL turns the bank's own format into
  [bank lines](domain.md#bank-line), so a change at a bank does not change the model.

## User

```meta
type: user
related: [.devbook/domain/banking/features.transactions.md#transactions]
```

The one person whose bank accounts Banking records. It is the same person as the
[user of Finance](../finance/context.md#user).

The person connects their banks, brings in the bank lines, and files them under their own
cost categories, as [Transactions](features.transactions.md#transactions) describes. The
person keeps the list of cost categories and the rules that file a line by itself.

Because there is only ever one user, the model does not record who made a change.

## Dependencies

### Outbound dependencies

Every row is an ACL, so the table leaves the pattern out. No contract is designed yet.

| Depends on | Why | Mechanism |
|---|---|---|
| bunq API | Brings the lines of the person's bunq accounts. | An online call. |
| RegioBank CSV export | Brings the lines of the person's RegioBank accounts. | A file the person picks. |
| Monthly.xlsx, the person's own workbook | Names the cost categories the list starts with. | A file the person picks, once. |

CSV is a text file of comma-separated values.

Each source reaches the model through the adapter that the
[Integration Seam](../../architecture/05-building-block-view.md#integration-seam) reserves. The
call to bunq follows
[External Integration](../../architecture/08-crosscutting-concepts.md#external-integration), so an
outage leaves local work untouched.

### Inbound dependents (known)

| Consumer | DDD pattern | What it relies on | Mechanism and contract |
|---|---|---|---|
| [Finance](../finance/context.md) | ACL, on Finance's side | The cost categories with their roles, the bank accounts with their balance, the categorised transactions, and Payment Match. | The adapter of the [Integration Seam](../../architecture/05-building-block-view.md#integration-seam). No contract is designed yet. |
| [Budgeting](../budgeting/context.md) | ACL, on Budgeting's side | The cost categories, which a budget line names by id. | In the app, through Banking's published language. No contract is designed yet. |
| [Finance](../finance/context.md) and [Budgeting](../budgeting/context.md) | Shared Kernel | [Money](../finance/domain.md#money), which all three contexts use for an amount. | No contract is designed yet. |
