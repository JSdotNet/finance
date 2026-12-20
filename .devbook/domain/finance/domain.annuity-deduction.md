# Annuity Deduction

```meta
type: domain
```

## Annuity Deduction

```meta
type: domain-service
aliases: [AnnuityDeduction, Lijfrenteaftrek]
related: [.devbook/domain/finance/domain.annuity-deduction.invariants.md#annuity-deduction, .devbook/domain/finance/domain.annuity-room.md#annuity-room, .devbook/domain/finance/domain.tax-year.md#tax-year, .devbook/domain/finance/domain.pay-estimate.md#pay-estimate, .devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/finance/features.pension.md#pension, .devbook/domain/finance/tax-years.md]
```

```mermaid
flowchart LR
    T[Bank transactions of the year] --> P[Deposited so far]
    P --> D[Deductible part of a deposit]
    R[Annuity room of the year] --> D
    E[Annuity rooms of earlier years] --> V[Reserve room]
    V --> D
    D --> F[Refund estimate]
    I[Taxable income of the year] --> F
    Y[Tax year] --> F
    Y --> L[Deposit deadline]
```

Annuity Deduction derives what a deposit into a pension annuity is worth in tax. The room of
the year sits on one [Annuity Room](domain.annuity-room.md#annuity-room), the
[reserve room](domain.md#reserve-room) on the rooms of earlier years, and the rates on the
[Tax Year](domain.tax-year.md#tax-year). The sum spans all three, so it is a service.

It records nothing. Its refund is an estimate, and the tax return decides the real amount.
A refund made with a provisional tax year is provisional too.

| It derives | From |
|---|---|
| Deposited | Banking's [transactions](../banking/domain.transaction.md#transaction) of the deduction year in the cost category with the role Pension deposit. |
| [Reserve room](domain.md#reserve-room) | The room left of the earlier years the tax year names, up to its maximum. |
| Deductible part of a deposit | The deposit against the room left of the year plus the reserve room. |
| Refund | The box 1 tax on the year's taxable income with the deposit deducted and without. |
| Deposit deadline | The deduction year. |

**Outside the estimate**

| Left out | What happens instead |
|---|---|
| Net pension premiums | The law takes them off the room. The estimate does not know them. |
| Tax on the pay-out | A pension annuity is taxed when it pays out. The refund shows the deduction only. |
| Other income and deductions of the tax return | The estimate takes the taxable income from the person's pay. |

Each of these is a rule of the tax year, in
[Annuity deduction 2026](tax-years.md#annuity-deduction-2026).

Invocation semantics: query/composition-oriented. Pension asks it for the room, the refund,
and the deadline, and other screens ask it for the deadline.

Its rules are on
[the invariants page](domain.annuity-deduction.invariants.md#annuity-deduction). What the
screens promise with these figures is in the [requirements](requirements.pension.md#pension).
