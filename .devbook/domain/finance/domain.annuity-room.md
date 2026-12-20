# Annuity Room

```meta
type: domain
```

## Annuity Room

```meta
type: aggregate
aliases: [AnnuityRoom, Jaarruimte]
related: [.devbook/domain/finance/domain.annuity-room.invariants.md#annuity-room, .devbook/domain/finance/features.pension.md#annuity-room, .devbook/domain/finance/domain.annuity-deduction.md#annuity-deduction, .devbook/domain/finance/domain.tax-year.md#annuity-rule, .devbook/domain/finance/tax-years.md, .devbook/domain/finance/domain.md#money]
```

The room the person has in one [deduction year](domain.md#deduction-year) to deduct deposits
into a [pension annuity](domain.md#pension-annuity). The Dutch word is jaarruimte. An annuity
room is identified by its deduction year. It is a consistency boundary because the inputs,
the room, and the deposits of one year belong to one tax return.

| Fact | Recorded or derived |
|---|---|
| Deduction year | Recorded: the year a deposit is deducted in, which identifies the room. |
| [Scheme Kind](#scheme-kind) | Recorded: which pension rules the person's scheme fell under in the year before. |
| Income of the year before | Recorded. |
| [Factor A](domain.md#factor-a) | Recorded, for a scheme under the old pension rules. |
| Pension premiums paid | Recorded, for a scheme under the new pension law. |
| Amount on the pension statement | Recorded, for a scheme whose premium rises with age. |
| Planned deposit | Recorded: what the person means to deposit before the deadline. |
| Deposited | Recorded: what the person paid into pension annuities in the deduction year. |
| [Premium base](domain.md#premium-base), room, and room left | Derived, with the [Annuity Rule](domain.tax-year.md#annuity-rule) of the tax year. |
| [Reserve room](domain.md#reserve-room), refund, and deadline | Derived by [Annuity Deduction](domain.annuity-deduction.md#annuity-deduction). |

The formulas and their values are those of the tax year, in
[Annuity deduction 2026](tax-years.md#annuity-deduction-2026). The rules are on
[the invariants page](domain.annuity-room.invariants.md#annuity-room).

### Scheme Kind

```meta
type: enum
aliases: [SchemeKind]
related: [.devbook/domain/finance/tax-years.md]
```

The pension rules a workplace scheme falls under. It decides which formula gives the room.

| Value | Meaning | The room takes off |
|---|---|---|
| Old pension rules | The scheme has not moved to the new pension law yet. | Factor A, times a multiplier. |
| New pension law | The scheme has moved to the new pension law. | The premiums paid in for old-age and partner pension. |
| Premium rising with age | An existing scheme whose premium rises with age. | Nothing: the pension statement states the room. |
