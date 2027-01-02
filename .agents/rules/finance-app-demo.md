---
name: finance-app-demo
description: The one Finance exception to the design/ rule - the whole product's design as a click demo, finance-app.demo.html.
---

# The Finance App Design Demo

This is Finance's one exception to `devbook-design.md`, which lets `design/` hold no HTML file but
`demo-template.html`.

`.devbook/design/finance-app.demo.html` is the whole product's design as a click demo, kept in
`design/` until the domain is modelled and its screens move to the contexts' demos. It follows
`devbook-demos.md` except that it may keep more than one variant, carries no personal data, and is
named by the `demo` field of `README.md#provenance`.

Run `dotnet run scripts/check-demo.cs` after changing it; CI runs the same check on its tables.

Render every screen before opening the pull request, at 1440, 1200, 1000, and 700 px wide, and fix in
that same pull request whatever runs past its card. Serve `.devbook/design/` on `127.0.0.1` for it,
because the browser refuses a `file:` address.
