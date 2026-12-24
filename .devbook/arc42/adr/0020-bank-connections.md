# Bank Connections

```meta
date: 2026-12-24
related: [.devbook/arc42/05-building-block-view.md#integration-seam, .devbook/arc42/08-crosscutting-concepts.md#external-integration, .devbook/arc42/08-crosscutting-concepts.md#privacy-and-security, .devbook/arc42/adr/0004-solution-structure.md, .devbook/arc42/11-risks-and-technical-debt.md#open-questions, .devbook/domain/banking/context.md, .devbook/domain/banking/domain.bank-connection.md#bank-connection, .devbook/domain/banking/domain.transaction-import.md#transaction-import]
c4: [finance.app.bunqadapter, finance.app.csvadapter, bunqapi, regiobank]
c4-touches: [finance.app.banking]
```

Banking reads bunq through bunq's public REST API with the person's own API key, from an
adapter that fetches only when the person starts an import. It reads RegioBank from a CSV
file the person exports and picks. Each adapter turns its source into
[bank lines](../../domain/banking/domain.md#bank-line), and the API secrets stay on each PC,
outside the replicated data folder.

| | bunq | RegioBank |
| --- | --- | --- |
| Adapter, in `Finance.Banking` | A folder `Bunq/` | A folder `RegioBank/` |
| Source | `https://api.bunq.com/v1/`, read-only calls | A CSV file the person exports at the bank |
| Trigger | The person starts an import | The person picks a file |
| Secrets | API key, RSA key pair, and tokens, per PC, protected by Windows | None |

## Why

```meta
```

- bunq offers an API key for an application that "only you have access to", and requires
  OAuth only for public projects ([authentication](https://doc.bunq.com/basics/authentication.md)).
  Finance has one user, who creates the key in the bunq app under Settings > Developers
  ([API keys](https://doc.bunq.com/basics/authentication/api-keys.md)).
- A session needs three calls first: an installation with the client's RSA public key, a
  device registration with the API key as its secret, and a session start
  ([installation](https://doc.bunq.com/tutorials/your-first-payment/creating-the-api-context/creating-the-installation.md),
  [device](https://doc.bunq.com/tutorials/your-first-payment/creating-the-api-context/device-registration.md),
  [session](https://doc.bunq.com/tutorials/your-first-payment/creating-the-api-context/start-a-session.md)).
  Setup endpoints allow as few as 10 requests a day
  ([rate limits](https://doc.bunq.com/basics/rate-limits.md)), so each PC registers once and
  keeps the result.
- A standard key is tied to the IP that registered it, and an IP cannot be added later. A
  wildcard key, set with "Allow All IP Addresses" in the app, works from any IPv4 address
  ([device registration](https://doc.bunq.com/tutorials/your-first-payment/creating-the-api-context/device-registration.md)).
  A laptop changes networks, so Finance needs a wildcard key.
- The key, the installation's private key, and the session token together act for the
  person's account. The data folder replicates through OneDrive, so
  [Privacy and Security](../08-crosscutting-concepts.md#privacy-and-security) keeps them
  out of it. Windows' data protection for the current user (DPAPI) encrypts them per user
  and per PC with nothing to host.
- bunq delivers callbacks only to an HTTPS URL it can reach
  ([callbacks](https://doc.bunq.com/basics/callbacks-webhooks.md)). Finance hosts nothing,
  per [the constraints](../02-constraints.md#technical-constraints), so it polls, and only
  when the person asks. That matches the domain:
  [Transaction Import](../../domain/banking/domain.transaction-import.md#transaction-import)
  is command-invoked.
- Listing payments returns the full history, newest first, up to 200 per page, with
  `older_url` for the next page ([pagination](https://doc.bunq.com/basics/pagination.md),
  [payment](https://doc.bunq.com/basics/bunq-api-objects/payment.md)). The adapter pages back
  until it meets a payment Banking already holds; Banking's duplicate skip covers any overlap.
- The adapter calls only `GET` on accounts and payments, besides the three setup calls.
  Banking moves no money, so the adapter never sends a request that creates a payment.
- bunq has deprecated its C# SDK: it is "no longer actively maintained"
  ([sdk_csharp](https://github.com/bunq/sdk_csharp)). The adapter speaks the documented HTTP
  API itself, with the body signature bunq specifies: SHA-256 with RSA PKCS#1 v1.5, Base64
  ([signing](https://doc.bunq.com/basics/signing.md)). The two docs pages disagree on which
  calls need it ([headers](https://doc.bunq.com/basics/headers.md)), so the adapter signs
  every `POST` it sends.
- The three setup calls are not safe to repeat, and their daily limit is low. The adapter never
  retries them by itself. The other calls use the standard resilience handler, per
  [External Integration](../08-crosscutting-concepts.md#external-integration).
- The owner chose a CSV export for RegioBank. It needs no credential, and the file passes
  through the adapter only, because Banking stores the bank lines.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| OAuth for bunq | bunq requires it for public projects, which Finance is not. It needs a registered client and redirect URL, and may need PSD2 registration ([OAuth](https://doc.bunq.com/basics/authentication/oauth.md)). |
| bunq's C# SDK | Deprecated by bunq. Its context file holds the account's keys and sits beside the executable by default ([README](https://raw.githubusercontent.com/bunq/sdk_csharp/1.26.11.51/README.md)). |
| Callbacks from bunq | They need a public HTTPS endpoint, which a desktop app without a server does not have. |
| A background schedule that fetches on its own | The domain makes an import the person's command, and an unattended fetch would spend the rate limit and the session without anyone reading the result. |
| Secrets in the data folder, encrypted by Finance | Finance would need a key to protect that key. The replicated copy would also carry them to every PC and to OneDrive's version history. |
| One registration shared by all PCs | It would put the private key and tokens in a replicated place. Each PC registers its own installation instead. |
| An aggregator or PSD2 provider in between | A paid third party with access to the person's accounts, for two banks the person can read directly. |
| RegioBank through PSD2 access | It needs a licensed third party, which one person's desktop app is not. |

## Consequences

```meta
```

- Finance makes its first outbound call to a bank. [The persistence record](0005-persistence.md)
  limits its own promise to storage.
- The person sets bunq up once per PC: create a wildcard API key and enter it. A new PC
  repeats the setup.
- A secret lost with a Windows profile is set up again; nothing in the data folder is lost.
- A bunq outage, a `429` for the rate limit, or an expired session ends that import with a
  message. Local work goes on, per [External Integration](../08-crosscutting-concepts.md#external-integration).
- Sandbox user creation is currently off at bunq ([sandbox users](https://doc.bunq.com/sandbox-users.md)),
  so the adapter's tests replay recorded responses rather than call a sandbox. Local runs use the
  scripted stand-in `Finance.Harness.Bunq`.
- A change in RegioBank's CSV layout breaks only the RegioBank adapter.
- What bunq leaves undocumented is open, as questions O7 to O12 in
  [Open Questions](../11-risks-and-technical-debt.md#open-questions).

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Drops the section that compared this record with a default. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Renumbered from 0012. | The numbers up to 0019 follow the organization's records. |
| 2026-12-23 | Proposed: the adapters are folders of `Finance.Banking`, and the setup calls are never retried automatically. | One project per module, per [Solution Structure](0004-solution-structure.md), and bunq's low limit on setup calls. |
| 2026-12-21 | Proposed: bunq through its REST API with a wildcard personal API key, fetched on the person's command, secrets per PC under DPAPI; RegioBank through a CSV file the person picks. | The owner chose bunq's API and RegioBank's CSV as the first sources for the new Banking context. |
