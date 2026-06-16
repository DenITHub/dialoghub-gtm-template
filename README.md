# DialogHub Chat Widget — Google Tag Manager Template

A GTM Community Gallery Custom Template that injects the
[DialogHub](https://dialoghub.cloud) AI chat & lead-capture widget for a tenant
ID you supply. It is an install adapter for the DialogHub web widget — not a
separate product.

## What it does

1. You enter your **DialogHub Tenant ID** (the template's one field).
2. The sandboxed tag sets `window.DialogHubConfig = { tenantId }` and injects
   `https://dialoghub.cloud/widget.js` (static URL, `inject_script` allowlisted).
3. The widget reads the tenant from the global and derives its own origin +
   endpoints from the script src. The DialogHub host decides AI chat (paid) vs
   a lead-capture bubble (free) — no per-plan configuration here.

## Get a Tenant ID

No DialogHub account yet? Get a **free** widget (no card) at
**https://dialoghub.cloud/signup?plan=free&source=gtm** and copy the Tenant ID from the
install screen.

## Install (once published)

In GTM: **Templates → Search Gallery → "DialogHub Chat Widget"** → add it, create
a tag from it, paste your Tenant ID, trigger on **All Pages**, publish.

## Consent (EU)

The tag declares `access_consent` for `functionality_storage` and loads the
widget only once that consent is granted (it registers a consent listener
otherwise). Configure the widget as a functional/necessary tag in your CMP if
appropriate for your site.

## Third-party note

`widget.js` loads Cloudflare Turnstile (`challenges.cloudflare.com`) **only** when
a tenant has configured a Turnstile site key. The default install (no
`data-turnstile-sitekey`) does **not** load Turnstile. This is page-context
behavior of the injected widget, not a sandbox `inject_script` action.

## Canonical source

This repository is the **published mirror** consumed by the GTM Community Gallery.
The canonical authoring home is the DialogHub monorepo
(`DenITHub/DialogHub` → `gtm-template/`, ADR-009). **Any change to the template is
made there first and then synced here** — keep both in lockstep to avoid drift.

## License

[Apache-2.0](LICENSE).
