# Account

```meta
type: domain
```

## Account

```meta
type: aggregate
aliases: [Paid from, Sub-account, Save from]
related: [.devbook/domain/finance/domain.account.invariants.md#account, .devbook/domain/finance/features.subscriptions.md#subscriptions, .devbook/domain/finance/features.savings-goals.md#savings-goals, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.md#cashback, .devbook/domain/banking/domain.bank-account.md#bank-account]
```

A place where the person's money sits or that the person pays from: a bank account, a
sub-account of one, or a payment card. It has an identity of its own and a name the person
recognises.

It is its own consistency boundary because several parts of the model point at the same
account. A [subscription](domain.subscription.md#subscription) names the account it is paid
from, and a [savings goal](domain.savings-goal.md#savings-goal) names the account that holds
its money. They hold the account's id and never the account itself.

An account comes to exist when Banking brings a
[bank account](../banking/domain.bank-account.md#bank-account), or when the Monthly.xlsx
workbook names one. Banking holds what the bank says of the account. Finance adds what the
person plans with it.

| Fact | Recorded or derived |
|---|---|
| Name | Recorded. |
| Bank account | Recorded: the id of the bank account of Banking, for an account Banking brings. |
| Balance | The balance the latest import reported. |
| [Buffer](#buffer) | Recorded, for an account the person wants one on. |
| Filled | Derived: the balance against the buffer. |

Finance records an account. It does nothing with it at the bank.

A payment card can pay [cashback](domain.md#cashback). The rules are on
[the invariants page](domain.account.invariants.md#account).

### Buffer

```meta
type: value-object
aliases: [Account buffer]
```

The amount the person wants an account to hold. It is one amount, and two are equal when
the amount is equal.

Finance sets the balance against it, so the person sees whether the account holds enough.
