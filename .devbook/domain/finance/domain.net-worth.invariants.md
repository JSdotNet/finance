# Invariants

```meta
type: invariants
```

> What the Net Worth service on [domain.net-worth.md](domain.net-worth.md) enforces. Each
> invariant is one claim and where it is enforced.

## Net Worth

```meta
type: invariants
related: [.devbook/domain/finance/domain.net-worth.md#net-worth]
```

> The invariants of the Net Worth domain service.

### Invariant: Net worth is the assets less the debts

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#assets, .devbook/domain/finance/domain.md#outstanding-debt]
```

The net worth without the house equals the assets less the outstanding debt, and can be
below zero.

Enforced at: Calculate()

### Invariant: The assets are the four asset groups together

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#assets]
```

The assets equal the sum of the value of the investments, the value of the crypto portfolio,
the savings, and the pension pots.

Enforced at: Calculate()

### Invariant: The house is in no figure

```meta
type: invariant
```

No value of the house counts in the assets or in the net worth, and the mortgage counts in
the debts like every other running loan.

Enforced at: Calculate()

### Invariant: The balance sheet adds up to the net worth

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#balance-sheet]
```

The asset lines of the balance sheet add up to the assets, its loan lines to the outstanding
debt, and its last line equals the net worth.

Enforced at: Calculate()

### Invariant: A pension annuity counts once

```meta
type: invariant
related: [.devbook/domain/finance/domain.investment-account.md#investment-kind, .devbook/domain/finance/domain.md#pension-annuity]
```

The value of a pension annuity counts under the pension pots, and not under the
investments.

Enforced at: Calculate()

### Invariant: The savings are the balances of all accounts

```meta
type: invariant
related: [.devbook/domain/finance/domain.account.md#account]
```

The savings in the assets equal the sum of the balances of all accounts, whether or not a
savings goal is linked to an account.

Enforced at: Calculate()

### Invariant: The debt-free year follows the strategy the person picked

```meta
type: invariant
related: [.devbook/domain/finance/domain.repayment-plan.md#repayment-strategy, .devbook/domain/finance/domain.md#debt-free, .devbook/domain/finance/context.md#picked-repayment-strategy]
```

The debt-free year is the year of the debt-free month under the
[picked repayment strategy](context.md#picked-repayment-strategy).

Enforced at: Calculate()
