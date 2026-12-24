# Security

```meta
date: 2026-12-24
related: [.devbook/arc42/08-crosscutting-concepts.md#privacy-and-security, .devbook/arc42/adr/0016-setting-up-mcp.md, .devbook/arc42/adr/0020-bank-connections.md, .devbook/arc42/11-risks-and-technical-debt.md#risks]
```

Finance has no sign-in of its own, because the Windows account and the OneDrive account guard the
data. Its secrets stay on the PC, encrypted by Windows for the current user.

## Compared with the Default

```meta
```

Adapted from the organization's [0011: Security](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0011-security.md). Finance serves one person on one PC, so most of it does not apply:

| Default | Finance |
| --- | --- |
| Sign-in at an OpenID Connect provider | Left out: the Windows account decides who opens Finance |
| Named policies, checked per call | Left out: one user, no roles |
| Rate limits on public endpoints | Left out: Finance has none |
| An audit record per write | Only a [call log for agents](0016-setting-up-mcp.md#rules-for-a-tool) |
| ASP.NET Core Data Protection for kept tokens | Windows data protection (DPAPI) |
| No implicit trust | Kept for the MCP server, which checks every call |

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
| A sign-in at an identity provider, the default | It needs a network, which breaks local-first. |
| A password on the application | The files stay readable outside Finance, so it guards nothing. |
| Encrypted data files | The user could no longer read their own records. |
| Secrets in the data folder, encrypted by Finance | Finance would need a key to protect that key. |

## Consequences

```meta
```

- Anyone with access to the Windows or OneDrive account can read the records.
  [Risk R4](../11-risks-and-technical-debt.md#risks) accepts that.
- A secret does not move to a new PC. The user sets it up again.

## How to Apply

```meta
```

- A credential goes through DPAPI into local application data. It never goes into the data folder, a
  log, or the repository.
- Finance never renders text from an import as HTML without sanitizing it.
- [Privacy and Security](../08-crosscutting-concepts.md#privacy-and-security) lists everything that
  can leave the PC. A change that adds a destination updates that list.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | A record of its own, with the number and structure of the organization's record 0011. | The choice sat in chapter 08 only. The owner wants the records in line with the app defaults. |
