# Security

```meta
date: 2026-12-24
related: [.devbook/arc42/08-crosscutting-concepts.md#privacy-and-security, .devbook/arc42/adr/0016-setting-up-mcp.md, .devbook/arc42/adr/0020-bank-connections.md, .devbook/arc42/11-risks-and-technical-debt.md#risks]
```

Finance has no sign-in of its own, because the Windows account and the OneDrive account guard the
data. Its secrets stay on the PC, encrypted by Windows for the current user.

## Why

```meta
```

- One person uses Finance, on their own PC. A sign-in would guard files that the same Windows account
  can open anyway.
- DPAPI encrypts a secret per user and per PC, and Finance has no key of its own to protect.
- The data folder goes to OneDrive, so a secret in it would leave the PC.
- Another program or a web page can reach a local port, so the MCP server trusts no caller.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| A sign-in at an identity provider | It needs a network, which breaks local-first. |
| Accounts and passwords that Finance keeps itself | It would build and guard what Windows already has. |
| A password on the application | The files stay readable outside Finance, so it guards nothing. |
| Encrypted data files | The user could no longer read their own records. |
| Secrets in the data folder, encrypted by Finance | Finance would need a key to protect that key. |

## Consequences

```meta
```

- Anyone with access to the Windows or OneDrive account can read the records.
  [Risk R4](../11-risks-and-technical-debt.md#risks) accepts that.
- A secret does not move to a new PC. The user sets it up again.

## Where Finance Differs

```meta
```

Finance serves one person on one PC. Most of the pattern guards a service with many users, so Finance
leaves it out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| Users sign in at an OpenID Connect provider, with Keycloak for local runs | None | The Windows account decides who opens Finance. |
| Named policies, a fallback policy, and a check per record | None | There is one user and there are no roles. |
| A web page never holds an access token; a backend keeps it | None | Finance has no web page and no access token of its own. |
| Rate limits on public endpoints | None | Finance has no public endpoint. |
| An audit record for every write and every refused attempt | A [call log for agents](0016-setting-up-mcp.md#rules-for-a-tool) only | The one user makes every other change. |
| Kept tokens under ASP.NET Core Data Protection | Windows data protection (DPAPI) | It needs no key ring of Finance's own. |
| A call between modules carries the user and is checked again | None | Every module runs for the same user, in one process. |

## How to Apply

```meta
```

- A credential goes through DPAPI into local application data. It never goes into the data folder, a
  log, or the repository.
- No secret appears in a trace, an error message, or a screen after the user entered it.
- Finance stores a token it issues to an agent only as a hash. How an agent gets a new one when it expires
  is settled with the first tool.
- The MCP server trusts no caller because of where it runs. It
  [checks every call](0016-setting-up-mcp.md#guarding-the-local-port).
- Finance never renders text from an import as HTML without sanitizing it.
- [Privacy and Security](../08-crosscutting-concepts.md#privacy-and-security) lists everything that
  can leave the PC. A change that adds a destination updates that list.

### Further Reading

- [How to use data protection](https://learn.microsoft.com/dotnet/standard/security/how-to-use-data-protection)

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | A record of its own, with the number and structure of the organization's record 0011. | The choice sat in chapter 08 only. The owner wants the records in line with the app defaults. |
