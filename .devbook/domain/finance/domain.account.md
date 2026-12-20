# Account

```meta
type: domain
```

## Account

```meta
type: aggregate
aliases: [Paid from]
related: [.devbook/domain/finance/domain.account.invariants.md#account, .devbook/domain/finance/features.subscriptions.md#subscriptions, .devbook/domain/finance/domain.md#cashback]
```

A place where the person's money sits or that the person pays from: a bank account, a
sub-account of one, or a payment card. It has an identity of its own and a name the person
recognises.

It is its own consistency boundary because several parts of the model point at the same
account. A [subscription](domain.subscription.md#subscription) names the account it is paid
from. They hold the account's id and never the account itself.

Finance records an account. It does nothing with it at the bank.

A payment card can pay [cashback](domain.md#cashback). The rule for it is on
[the invariants page](domain.account.invariants.md#account).
