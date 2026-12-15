# Finance

```meta
index: root
type: context
c4: [finance.app]
related: [.devbook/domain/finance/domain.md, .devbook/arc42/05-building-block-view.md]
demo: [.devbook/design/finance-app.demo.html]
```

Finance keeps the record of one person's own money and lets that person work with it. The
model is not designed yet: which concepts it holds is an open question, listed on
[domain.md](domain.md).

Inside the boundary: the personal finances of one person, as that person records and reviews
them in the desktop app.

Outside it: several things are deliberately left out, and no other context answers them.

- Finance serves one person, so it knows nothing of a second user or a shared household.
- Finance does not synchronise data. The files sit in the person's OneDrive folder, and
  OneDrive itself moves them between machines.
- Finance is not bookkeeping for a business. It keeps no ledger for a company and produces
  no tax or statutory reports.
- Finance does not move money. It records what happened and never pays, transfers, or
  trades on the person's behalf.

**Domain Model**

`Finance.Domain` implements the one bounded context, `finance`. Its aggregates, rules, and
ubiquitous language are the authority of
[`.devbook/domain/finance/domain.md`](domain.md). Code, UI text, and these
chapters use that language and do not define terms of their own.

**Published languages**

None. Finance has no other context to publish to, and nothing outside the app consumes its
data.

**Strategic rules**

- Finance stays one bounded context until a part of the domain needs its own language and
  its own rules. Splitting it is a decision worth an `arc42/adr/` record.
- When an external API arrives, its data enters Finance through an anti-corruption layer
  (ACL). The ACL translates the provider's terms into Finance's own terms, so a change of
  provider does not change the model.

## User

```meta
type: user
```

The one person whose finances the app records. That person installs the desktop app, owns
the files in their own OneDrive folder, and is the only one who reads or changes them.

Because there is only ever one user, the model does not record who made a change.

## Dependencies

### Outbound dependencies

| Depends on (context/module) | DDD pattern | Integration mechanism | Contract | Why |
|---|---|---|---|---|
| External API (anticipated, not designed) | ACL | Not designed | None yet | Finance expects to call one at some point. Which API, and what it needs, is open. |

### Inbound dependents (known)

None. Nothing outside the app reads Finance's data.
