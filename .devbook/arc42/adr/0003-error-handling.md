# Error Handling

```meta
date: 2026-12-23
related: [.devbook/arc42/05-building-block-view.md#level-1, .devbook/arc42/adr/0013-application-layer.md, .devbook/arc42/adr/0014-domain-layer.md, .devbook/arc42/08-crosscutting-concepts.md#persistence]
```

An expected outcome is a `Result<T>` from the package `JSdotNet.Results`: a C# 15 union of
`Ok<T>` and `Failure`, matched with an exhaustive `switch`. An unexpected technical fault stays
an exception until the [handler pipeline](0013-application-layer.md) turns it into a `Failure`.
The Razor components turn a `Failure` into a message for the user.

## Why

```meta
```

- A rule the user can break, such as an invalid amount, is a normal outcome and not a fault.
  A `Result` makes that outcome part of the method's signature.
- With a union, a caller cannot read the value without handling the failure. The build treats
  the warning for a missing case, CS8509, as an error.
- Tests assert on a returned value instead of catching an exception, which keeps the success
  and failure paths equally easy to test.
- A technical fault stays an exception inside a handler, because no caller can handle it as a
  business outcome. Examples are a read or write that fails, a file that does not deserialize,
  and a data file that OneDrive has locked.
- The error code is machine-readable, so the UI and an MCP tool pick their message from the code
  and never parse the text.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Exceptions for every failure | An expected rule failure then looks like a crash, the contract is invisible in the signature, and tests must catch instead of assert. |
| A `Result` record of Finance's own with a success flag | A caller can read the value without checking the flag. The union makes that impossible. |
| A third-party library such as FluentResults, ErrorOr, or OneOf | `JSdotNet.Results` is already the shape the handlers and domain rules return. |
| Error codes only, with no value or message | The caller then needs a second channel for the value, and every screen must map every code to text on its own. |

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-23 | Proposed: the union `Result<T>` of `JSdotNet.Results` instead of Finance's own record with a success flag. | The organization's [ADR 0007](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0007-application-layer.md) lets the compiler check that every outcome is handled. |
| 2026-10-08 | Proposed: `Result` and `Result<T>` for expected outcomes, exceptions for technical faults, and the UI mapping a failed `Result` to a message. | Adopted from the organization's former ADR 0004 (result objects for expected failures). |
